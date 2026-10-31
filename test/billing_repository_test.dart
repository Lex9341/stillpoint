import 'package:dio/dio.dart';
import 'package:flip_focus/data/network/api_client.dart';
import 'package:flip_focus/data/network/token_store.dart';
import 'package:flip_focus/data/repositories/billing_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_dio_adapter.dart';
import 'support/in_memory_secure_store.dart';

ApiClient _buildClient(FakeHandler handler) {
  final dio = Dio(BaseOptions(baseUrl: 'http://test'))
    ..httpClientAdapter = FakeDioAdapter(handler);
  return ApiClient(
    dio: dio,
    tokenStore: TokenStore(storage: InMemorySecureStore()),
  );
}

PurchaseDetails _purchase({
  required PurchaseStatus status,
  String productID = vipProductId,
  String token = 'purchase-token-1',
}) => PurchaseDetails(
  productID: productID,
  status: status,
  transactionDate: '1750000000000',
  verificationData: PurchaseVerificationData(
    localVerificationData: 'local',
    serverVerificationData: token,
    source: 'google_play',
  ),
)..pendingCompletePurchase = false;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  BillingRepository repoWith({
    FakeHandler? server,
    Set<String>? owned,
    bool storeAnswers = true,
  }) => BillingRepository(
    apiClient: _buildClient(server ?? (_) => const FakeResponse(503, {})),
    purchaseStream: const Stream.empty(),
    ownedProducts: () async => storeAnswers ? (owned ?? <String>{}) : null,
  );

  group('Google Play decides on the device', () {
    test('owning vip_lifetime unlocks VIP without any server', () async {
      final repo = repoWith(owned: {vipProductId});
      await repo.initialize();
      expect(repo.hasVip, isTrue);
    });

    test('a refunded purchase (no longer owned) withdraws VIP', () async {
      SharedPreferences.setMockInitialValues({'billing.vip_owned': true});
      final repo = repoWith(owned: {});
      await repo.initialize();
      expect(repo.hasVip, isFalse);
    });

    test('offline (store gives no answer) keeps the cached VIP', () async {
      SharedPreferences.setMockInitialValues({'billing.vip_owned': true});
      final repo = repoWith(storeAnswers: false);
      await repo.initialize();
      expect(repo.hasVip, isTrue);
    });

    test(
      'restorePurchases finds the purchase or says it is not there',
      () async {
        final found = repoWith(owned: {vipProductId});
        await found.restorePurchases();
        expect(found.hasVip, isTrue);
        expect(found.lastError, isNull);

        final missing = repoWith(owned: {});
        await missing.restorePurchases();
        expect(missing.hasVip, isFalse);
        expect(missing.lastError, BillingError.vipNotFound);
      },
    );
  });

  group('purchase updates', () {
    test(
      'a purchase unlocks VIP at once and is reported to the server',
      () async {
        RequestOptions? seen;
        final repo = repoWith(
          server: (options) {
            seen = options;
            return const FakeResponse(200, {'status': 'active'});
          },
        );
        repo.isPurchasing = true;
        await repo.handlePurchaseUpdates([
          _purchase(status: PurchaseStatus.purchased),
        ]);
        expect(repo.hasVip, isTrue);
        expect(repo.isPurchasing, isFalse);
        await pumpEventQueue();
        expect(seen?.path, '/v1/billing/google/verify');
        expect((seen?.data as Map)['purchaseToken'], 'purchase-token-1');
      },
    );

    test('VIP stays unlocked when the server is unreachable', () async {
      final repo = repoWith(
        server: (_) => const FakeResponse(500, {'error': 'down'}),
      );
      await repo.handlePurchaseUpdates([
        _purchase(status: PurchaseStatus.purchased),
      ]);
      await pumpEventQueue();
      expect(repo.hasVip, isTrue);
      expect(repo.lastError, isNull);
    });

    test('a pending payment does not unlock VIP but is shown', () async {
      final repo = repoWith();
      await repo.handlePurchaseUpdates([
        _purchase(status: PurchaseStatus.pending),
      ]);
      expect(repo.hasVip, isFalse);
      expect(repo.isPending, isTrue);
    });

    test('a failed purchase records the error', () async {
      final repo = repoWith();
      repo.isPurchasing = true;
      await repo.handlePurchaseUpdates([
        _purchase(status: PurchaseStatus.error),
      ]);
      expect(repo.isPurchasing, isFalse);
      expect(repo.lastError, isNotNull);
      expect(repo.hasVip, isFalse);
    });

    test('purchases of other products are ignored', () async {
      final repo = repoWith();
      await repo.handlePurchaseUpdates([
        _purchase(
          status: PurchaseStatus.purchased,
          productID: 'something_else',
        ),
      ]);
      expect(repo.hasVip, isFalse);
    });
  });

  group('server entitlement is additive', () {
    test('the server can grant VIP to the account', () async {
      final repo = repoWith(
        server: (_) => const FakeResponse(200, {'hasEntitlement': true}),
      );
      await repo.refreshEntitlement();
      expect(repo.hasVip, isTrue);
      repo.clearLocalEntitlement();
      expect(repo.hasVip, isFalse);
    });

    test(
      'signing out does not take away what Google Play says the device owns',
      () async {
        final repo = repoWith(owned: {vipProductId});
        await repo.initialize();
        repo.clearLocalEntitlement();
        expect(repo.hasVip, isTrue);
      },
    );
  });
}
