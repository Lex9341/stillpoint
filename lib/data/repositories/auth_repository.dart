import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../network/api_client.dart';
import '../network/token_store.dart';
import 'billing_repository.dart';

class AuthResult {
  const AuthResult.success() : errorMessage = null;
  const AuthResult.failure(String message) : errorMessage = message;

  final String? errorMessage;
  bool get isSuccess => errorMessage == null;
}

/// Accounts are additive: the app works fully offline without ever calling
/// initialize()/register()/login(). This only talks to the network when the
/// user explicitly opts in from the Account screen.
class AuthRepository extends ChangeNotifier {
  AuthRepository({
    ApiClient? apiClient,
    TokenStore? tokenStore,
    BillingRepository? billingRepository,
  }) : _apiClient = apiClient ?? ApiClient.instance,
       _tokenStore = tokenStore ?? TokenStore.instance,
       _billingRepository = billingRepository ?? BillingRepository.instance {
    // A rejected refresh clears the stored tokens; reflect that in UI state
    // instead of showing "signed in" with no credentials left.
    _apiClient.onSignedOut = _handleForcedSignOut;
  }

  static final instance = AuthRepository();

  final ApiClient _apiClient;
  final TokenStore _tokenStore;
  final BillingRepository _billingRepository;

  bool isSignedIn = false;
  String? currentEmail;

  Future<void> initialize() async {
    final refreshToken = await _tokenStore.readRefreshToken();
    currentEmail = await _tokenStore.readEmail();
    isSignedIn = refreshToken != null;
    notifyListeners();
  }

  Future<AuthResult> register(String email, String password) =>
      _submit('/v1/auth/register', email, password);

  Future<AuthResult> login(String email, String password) =>
      _submit('/v1/auth/login', email, password);

  Future<AuthResult> _submit(String path, String email, String password) async {
    try {
      final response = await _apiClient.dio.post<Map<String, dynamic>>(
        path,
        data: {'email': email, 'password': password},
      );
      final data = response.data;
      final accessToken = data?['accessToken'] as String?;
      final refreshToken = data?['refreshToken'] as String?;
      final user = data?['user'];
      final serverEmail = (user is Map<String, dynamic>)
          ? user['email'] as String?
          : null;
      if (accessToken == null || refreshToken == null || serverEmail == null) {
        return AuthResult.failure(
          'Unexpected server response. Please try again later.',
        );
      }
      await _tokenStore.save(
        accessToken: accessToken,
        refreshToken: refreshToken,
        email: serverEmail,
      );
      currentEmail = serverEmail;
      isSignedIn = true;
      notifyListeners();
      // This account's VIP status might differ from whatever was cached
      // for a previous session/account - fetch the real value for it
      // rather than keep showing a stale one.
      unawaited(_billingRepository.refreshEntitlement());
      return const AuthResult.success();
    } on DioException catch (error) {
      return AuthResult.failure(_errorMessage(error));
    } on Object {
      return AuthResult.failure(
        'Unexpected server response. Please try again later.',
      );
    }
  }

  /// Permanent deletion of the account and all server-side data. Local
  /// session history on this device is untouched (that's a separate,
  /// explicit action via the History screen).
  Future<AuthResult> deleteAccount(String password) async {
    try {
      await _apiClient.dio.delete<void>(
        '/v1/account',
        data: {'password': password},
      );
      await _tokenStore.clear();
      isSignedIn = false;
      currentEmail = null;
      notifyListeners();
      _billingRepository.clearLocalEntitlement();
      return const AuthResult.success();
    } on DioException catch (error) {
      return AuthResult.failure(_errorMessage(error));
    } on Object {
      return AuthResult.failure(
        'Unexpected server response. Please try again later.',
      );
    }
  }

  /// The [ApiClient] cleared the tokens after a failed refresh. When that
  /// happens the session is gone for good, so the account UI must stop
  /// claiming the user is signed in.
  void _handleForcedSignOut() {
    scheduleMicrotask(() {
      if (!isSignedIn && currentEmail == null) return;
      isSignedIn = false;
      currentEmail = null;
      notifyListeners();
      _billingRepository.clearLocalEntitlement();
    });
  }

  Future<void> signOut() async {
    final refreshToken = await _tokenStore.readRefreshToken();
    await _tokenStore.clear();
    isSignedIn = false;
    currentEmail = null;
    notifyListeners();
    _billingRepository.clearLocalEntitlement();
    if (refreshToken == null) return;
    try {
      await _apiClient.dio.post<void>(
        '/v1/auth/logout',
        data: {'refreshToken': refreshToken},
      );
    } on Object {
      // Best-effort: local sign-out already happened either way.
    }
  }

  String _errorMessage(DioException error) {
    final data = error.response?.data;
    if (data is Map && data['error'] is String) return data['error'] as String;
    return 'Network error. Check your connection and try again.';
  }
}
