import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/api_client.dart';

/// Product id of the one-time "lifetime VIP" in Google Play Console
/// (Monetize → Products → In-app products). Must match exactly.
const vipProductId = 'vip_lifetime';

const _cacheKey = 'billing.vip_owned';

/// Error codes the UI translates (see the VIP card).
abstract final class BillingError {
  static const storeUnavailable = 'store_unavailable';
  static const vipUnavailable = 'vip_unavailable';
  static const vipNotFound = 'vip_not_found';
  static const failed = 'purchase_failed';
}

/// Which product ids Google Play says this user owns right now, or null when
/// the store can't be asked (no Play Store, offline). Injectable for tests.
typedef OwnedProductsQuery = Future<Set<String>?> Function();

/// The VIP unlock, decided on the device by Google Play.
///
/// Play is the source of truth: on start the app asks Play which purchases
/// the user currently owns (a refunded purchase is no longer listed, so VIP
/// is withdrawn on the next start). The last answer is cached so VIP keeps
/// working offline. When a Stillpoint server is reachable the purchase is
/// also reported to it (account-wide entitlement, other platforms), but VIP
/// never depends on that server being up.
class BillingRepository extends ChangeNotifier {
  BillingRepository({
    ApiClient? apiClient,
    InAppPurchase? inAppPurchase,
    Stream<List<PurchaseDetails>>? purchaseStream,
    OwnedProductsQuery? ownedProducts,
    Future<SharedPreferences> Function()? prefs,
  }) : _apiClient = apiClient ?? ApiClient.instance,
       _injectedInAppPurchase = inAppPurchase,
       // ignore: prefer_initializing_formals
       _purchaseStream = purchaseStream,
       _ownedProductsOverride = ownedProducts,
       _prefs = prefs ?? SharedPreferences.getInstance;

  static final instance = BillingRepository();

  final ApiClient _apiClient;
  final InAppPurchase? _injectedInAppPurchase;
  final Stream<List<PurchaseDetails>>? _purchaseStream;
  final OwnedProductsQuery? _ownedProductsOverride;
  final Future<SharedPreferences> Function() _prefs;
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  /// Lazy so tests that inject [_purchaseStream] and never trigger a real
  /// purchase flow don't touch `InAppPurchase.instance` at all - accessing it
  /// eagerly starts a platform store connection, which has no test double.
  InAppPurchase get _inAppPurchase =>
      _injectedInAppPurchase ?? InAppPurchase.instance;

  /// Owned per Google Play (cached), or granted to the account by the server.
  bool get hasVip => _ownedOnDevice || _grantedByServer;

  /// Tests: stand-in for an account grant from the server.
  @visibleForTesting
  set hasVip(bool value) {
    _grantedByServer = value;
    _ownedOnDevice = false;
    notifyListeners();
  }

  bool _ownedOnDevice = false;
  bool _grantedByServer = false;

  bool isPurchasing = false;

  /// The purchase is waiting for payment (e.g. cash at a terminal) - VIP
  /// unlocks by itself once Google confirms it.
  bool isPending = false;

  /// One of the [BillingError] codes, or Google Play's own message.
  String? lastError;

  /// Price as Google Play shows it to this user, localised ("299 ₽").
  String? price;

  Future<void> initialize() async {
    _ownedOnDevice = (await _prefs()).getBool(_cacheKey) ?? false;
    notifyListeners();
    if (_purchaseStream != null || await _isStoreAvailable()) {
      _subscription ??= (_purchaseStream ?? _inAppPurchase.purchaseStream)
          .listen(handlePurchaseUpdates);
    }
    await syncWithStore();
    unawaited(_loadPrice());
    unawaited(refreshEntitlement());
  }

  Future<bool> _isStoreAvailable() async {
    try {
      return await _inAppPurchase.isAvailable();
    } on Object {
      return false;
    }
  }

  Future<Set<String>?> _queryOwned() async {
    if (_ownedProductsOverride != null) return _ownedProductsOverride();
    if (!await _isStoreAvailable()) return null;
    try {
      final android = _inAppPurchase
          .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>();
      // ignore: deprecated_member_use
      final response = await android.queryPastPurchases();
      if (response.error != null) return null;
      return {
        for (final p in response.pastPurchases)
          if (p.status == PurchaseStatus.purchased ||
              p.status == PurchaseStatus.restored)
            p.productID,
      };
    } on Object {
      return null;
    }
  }

  /// Ask Google Play what the user owns now. A refund removes the purchase
  /// from this list, so VIP is withdrawn; no answer (offline) keeps the cache.
  Future<void> syncWithStore() async {
    final owned = await _queryOwned();
    if (owned == null) return;
    await _setOwned(owned.contains(vipProductId));
  }

  /// "Restore purchases": the same check, on demand (new phone, reinstall).
  Future<void> restorePurchases() async {
    lastError = null;
    await syncWithStore();
    if (!hasVip) lastError = BillingError.vipNotFound;
    notifyListeners();
  }

  Future<void> _setOwned(bool owned) async {
    _ownedOnDevice = owned;
    await (await _prefs()).setBool(_cacheKey, owned);
    notifyListeners();
  }

  Future<void> _loadPrice() async {
    if (!await _isStoreAvailable()) return;
    try {
      final response = await _inAppPurchase.queryProductDetails({vipProductId});
      if (response.productDetails.isNotEmpty) {
        price = response.productDetails.first.price;
        notifyListeners();
      }
    } on Object {
      // No price label: the button still works, Play shows the price itself.
    }
  }

  /// Account-wide entitlement from the Stillpoint server, when one is
  /// configured and reachable. Purely additive: it can grant, never revoke
  /// what Google Play says this device owns.
  Future<void> refreshEntitlement() async {
    if (!_apiClient.isConfigured) return;
    try {
      final response = await _apiClient.dio.get<Map<String, dynamic>>(
        '/v1/billing/entitlement',
      );
      _grantedByServer = response.data?['hasEntitlement'] == true;
      notifyListeners();
    } on Object {
      // Best-effort; no server is a normal state.
    }
  }

  /// Call when the signed-in account goes away or changes: a server grant
  /// belongs to an account. What Google Play says this device owns stays.
  void clearLocalEntitlement() {
    _grantedByServer = false;
    notifyListeners();
  }

  Future<void> purchaseVip() async {
    if (!await _inAppPurchase.isAvailable()) {
      lastError = BillingError.storeUnavailable;
      notifyListeners();
      return;
    }
    final response = await _inAppPurchase.queryProductDetails({vipProductId});
    if (response.productDetails.isEmpty) {
      lastError = BillingError.vipUnavailable;
      notifyListeners();
      return;
    }
    isPurchasing = true;
    lastError = null;
    notifyListeners();
    await _inAppPurchase.buyNonConsumable(
      purchaseParam: PurchaseParam(
        productDetails: response.productDetails.first,
      ),
    );
  }

  @visibleForTesting
  Future<void> handlePurchaseUpdates(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      if (purchase.productID != vipProductId) {
        if (purchase.pendingCompletePurchase) {
          await _inAppPurchase.completePurchase(purchase);
        }
        continue;
      }
      switch (purchase.status) {
        case PurchaseStatus.pending:
          isPending = true;
          isPurchasing = false;
          notifyListeners();
        case PurchaseStatus.error:
          isPurchasing = false;
          lastError = purchase.error?.message ?? BillingError.failed;
          notifyListeners();
        case PurchaseStatus.canceled:
          isPurchasing = false;
          notifyListeners();
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          isPurchasing = false;
          isPending = false;
          lastError = null;
          await _setOwned(true);
          unawaited(_reportToServer(purchase));
      }
      // Completing acknowledges the purchase with Google; without it Play
      // refunds the user automatically after three days.
      if (purchase.pendingCompletePurchase) {
        await _inAppPurchase.completePurchase(purchase);
      }
    }
  }

  Future<void> _reportToServer(PurchaseDetails purchase) async {
    if (!_apiClient.isConfigured) return;
    try {
      final response = await _apiClient.dio.post<Map<String, dynamic>>(
        '/v1/billing/google/verify',
        data: {
          'productId': purchase.productID,
          'purchaseToken': purchase.verificationData.serverVerificationData,
        },
      );
      if (response.data?['status'] == 'active') {
        _grantedByServer = true;
        notifyListeners();
      }
    } on Object {
      // No server or not reachable: VIP is already unlocked by Google Play.
    }
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }
}
