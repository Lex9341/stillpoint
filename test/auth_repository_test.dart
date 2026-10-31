import 'package:dio/dio.dart';
import 'package:flip_focus/data/network/api_client.dart';
import 'package:flip_focus/data/network/token_store.dart';
import 'package:flip_focus/data/repositories/auth_repository.dart';
import 'package:flip_focus/data/repositories/billing_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_dio_adapter.dart';
import 'support/in_memory_secure_store.dart';

ApiClient _buildClient(FakeHandler handler, {InMemorySecureStore? store}) {
  final dio = Dio(BaseOptions(baseUrl: 'http://test'))
    ..httpClientAdapter = FakeDioAdapter(handler);
  final tokenStore = TokenStore(storage: store ?? InMemorySecureStore());
  return ApiClient(dio: dio, tokenStore: tokenStore);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AuthRepository.register', () {
    test('signs in on success and persists tokens', () async {
      final store = InMemorySecureStore();
      final apiClient = _buildClient(store: store, (options) {
        expect(options.path, '/v1/auth/register');
        final body = options.data as Map;
        return FakeResponse(201, {
          'accessToken': 'access-1',
          'refreshToken': 'refresh-1',
          'user': {'id': 'u1', 'email': body['email']},
        });
      });
      final auth = AuthRepository(
        apiClient: apiClient,
        tokenStore: TokenStore(storage: store),
      );

      final result = await auth.register('new@example.com', 'password123');

      expect(result.isSuccess, isTrue);
      expect(auth.isSignedIn, isTrue);
      expect(auth.currentEmail, 'new@example.com');
      expect(await store.read('ff_refresh_token'), 'refresh-1');
    });

    test('surfaces the server error message on failure', () async {
      final apiClient = _buildClient((options) {
        return FakeResponse(409, {'error': 'An account already exists.'});
      });
      final auth = AuthRepository(apiClient: apiClient);

      final result = await auth.register('dup@example.com', 'password123');

      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, 'An account already exists.');
      expect(auth.isSignedIn, isFalse);
    });
  });

  group('AuthRepository.login', () {
    test('signs in on success', () async {
      final apiClient = _buildClient((options) {
        expect(options.path, '/v1/auth/login');
        return FakeResponse(200, {
          'accessToken': 'access-2',
          'refreshToken': 'refresh-2',
          'user': {'id': 'u1', 'email': 'existing@example.com'},
        });
      });
      final auth = AuthRepository(
        apiClient: apiClient,
        tokenStore: TokenStore(storage: InMemorySecureStore()),
      );

      final result = await auth.login('existing@example.com', 'password123');

      expect(result.isSuccess, isTrue);
      expect(auth.currentEmail, 'existing@example.com');
    });

    test('reports invalid credentials without signing in', () async {
      final apiClient = _buildClient((options) {
        return FakeResponse(401, {'error': 'Invalid email or password.'});
      });
      final auth = AuthRepository(
        apiClient: apiClient,
        tokenStore: TokenStore(storage: InMemorySecureStore()),
      );

      final result = await auth.login('nobody@example.com', 'wrong');

      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, 'Invalid email or password.');
      expect(auth.isSignedIn, isFalse);
    });
  });

  group('AuthRepository.initialize', () {
    test('restores signed-in state from persisted tokens', () async {
      final store = InMemorySecureStore();
      await store.write('ff_refresh_token', 'refresh-3');
      await store.write('ff_account_email', 'restored@example.com');
      final auth = AuthRepository(
        apiClient: _buildClient((options) => const FakeResponse(200, {})),
        tokenStore: TokenStore(storage: store),
      );

      await auth.initialize();

      expect(auth.isSignedIn, isTrue);
      expect(auth.currentEmail, 'restored@example.com');
    });

    test('stays signed out when no tokens are persisted', () async {
      final auth = AuthRepository(
        apiClient: _buildClient((options) => const FakeResponse(200, {})),
        tokenStore: TokenStore(storage: InMemorySecureStore()),
      );

      await auth.initialize();

      expect(auth.isSignedIn, isFalse);
    });
  });

  group('AuthRepository.signOut', () {
    test('clears local session and notifies the server', () async {
      final store = InMemorySecureStore();
      var logoutCalled = false;
      final apiClient = _buildClient(store: store, (options) {
        if (options.path == '/v1/auth/register') {
          return const FakeResponse(201, {
            'accessToken': 'access-4',
            'refreshToken': 'refresh-4',
            'user': {'id': 'u1', 'email': 'signout@example.com'},
          });
        }
        expect(options.path, '/v1/auth/logout');
        logoutCalled = true;
        return const FakeResponse(204, null);
      });
      final auth = AuthRepository(
        apiClient: apiClient,
        tokenStore: TokenStore(storage: store),
      );
      await auth.register('signout@example.com', 'password123');

      await auth.signOut();

      expect(auth.isSignedIn, isFalse);
      expect(auth.currentEmail, isNull);
      expect(await store.read('ff_refresh_token'), isNull);
      expect(logoutCalled, isTrue);
    });
  });

  group('AuthRepository.deleteAccount', () {
    test('clears local session on success', () async {
      final store = InMemorySecureStore();
      final apiClient = _buildClient(store: store, (options) {
        if (options.path == '/v1/auth/register') {
          return const FakeResponse(201, {
            'accessToken': 'access-5',
            'refreshToken': 'refresh-5',
            'user': {'id': 'u1', 'email': 'deleteme@example.com'},
          });
        }
        expect(options.path, '/v1/account');
        expect(options.method, 'DELETE');
        return const FakeResponse(204, null);
      });
      final auth = AuthRepository(
        apiClient: apiClient,
        tokenStore: TokenStore(storage: store),
      );
      await auth.register('deleteme@example.com', 'password123');

      final result = await auth.deleteAccount('password123');

      expect(result.isSuccess, isTrue);
      expect(auth.isSignedIn, isFalse);
      expect(await store.read('ff_refresh_token'), isNull);
    });

    test('surfaces an incorrect-password error and stays signed in', () async {
      final store = InMemorySecureStore();
      final apiClient = _buildClient(store: store, (options) {
        if (options.path == '/v1/auth/register') {
          return const FakeResponse(201, {
            'accessToken': 'access-6',
            'refreshToken': 'refresh-6',
            'user': {'id': 'u1', 'email': 'deleteme2@example.com'},
          });
        }
        // The wrong password is rejected on the account endpoint while the
        // tokens themselves are still valid, so the client succeeds in
        // refreshing them. The session must survive the failed delete.
        if (options.path == '/v1/auth/refresh') {
          return const FakeResponse(200, {
            'accessToken': 'access-6b',
            'refreshToken': 'refresh-6b',
          });
        }
        return const FakeResponse(401, {'error': 'Incorrect password.'});
      });
      final auth = AuthRepository(
        apiClient: apiClient,
        tokenStore: TokenStore(storage: store),
      );
      await auth.register('deleteme2@example.com', 'password123');

      final result = await auth.deleteAccount('wrong-password');

      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, 'Incorrect password.');
      expect(auth.isSignedIn, isTrue);
    });

    test(
      'signs out when a refresh fails on an authenticated request',
      () async {
        final store = InMemorySecureStore();
        // The session is genuinely dead: the delete hits a 401 that cannot be
        // recovered because the refresh endpoint rejects us too. The account
        // UI must then stop claiming the user is signed in.
        final apiClient = _buildClient(store: store, (options) {
          if (options.path == '/v1/auth/register') {
            return const FakeResponse(201, {
              'accessToken': 'access-6c',
              'refreshToken': 'refresh-6c',
              'user': {'id': 'u1', 'email': 'deadsession@example.com'},
            });
          }
          return const FakeResponse(401, {'error': 'Unauthorized.'});
        });
        final auth = AuthRepository(
          apiClient: apiClient,
          tokenStore: TokenStore(storage: store),
        );
        await auth.register('deadsession@example.com', 'password123');

        final result = await auth.deleteAccount('password123');

        expect(result.isSuccess, isFalse);
        expect(await store.read('ff_refresh_token'), isNull);
        // Force sign-out runs on a microtask, so let the event loop turn.
        await Future<void>.delayed(Duration.zero);
        expect(auth.isSignedIn, isFalse);
      },
    );
  });

  group('AuthRepository VIP entitlement handling', () {
    test(
      'signing in refreshes entitlement for the account just signed into',
      () async {
        final store = InMemorySecureStore();
        final apiClient = _buildClient(store: store, (options) {
          if (options.path == '/v1/auth/login') {
            return const FakeResponse(200, {
              'accessToken': 'access-7',
              'refreshToken': 'refresh-7',
              'user': {'id': 'u1', 'email': 'vip@example.com'},
            });
          }
          expect(options.path, '/v1/billing/entitlement');
          return const FakeResponse(200, {'hasEntitlement': true});
        });
        final billing = BillingRepository(apiClient: apiClient);
        final auth = AuthRepository(
          apiClient: apiClient,
          tokenStore: TokenStore(storage: store),
          billingRepository: billing,
        );

        await auth.login('vip@example.com', 'password123');
        // refreshEntitlement is intentionally fire-and-forget so sign-in
        // doesn't block on it - give it a moment to actually land.
        await Future<void>.delayed(const Duration(milliseconds: 200));

        expect(billing.hasVip, isTrue);
      },
    );

    test('signing out clears any cached VIP entitlement immediately', () async {
      final store = InMemorySecureStore();
      final apiClient = _buildClient(store: store, (options) {
        if (options.path == '/v1/auth/register') {
          return const FakeResponse(201, {
            'accessToken': 'access-8',
            'refreshToken': 'refresh-8',
            'user': {'id': 'u1', 'email': 'wasvip@example.com'},
          });
        }
        return const FakeResponse(204, null);
      });
      final billing = BillingRepository(apiClient: apiClient)..hasVip = true;
      final auth = AuthRepository(
        apiClient: apiClient,
        tokenStore: TokenStore(storage: store),
        billingRepository: billing,
      );
      await auth.register('wasvip@example.com', 'password123');
      expect(billing.hasVip, isTrue);

      await auth.signOut();

      expect(billing.hasVip, isFalse);
    });

    test('deleting the account clears any cached VIP entitlement', () async {
      final store = InMemorySecureStore();
      final apiClient = _buildClient(store: store, (options) {
        if (options.path == '/v1/auth/register') {
          return const FakeResponse(201, {
            'accessToken': 'access-9',
            'refreshToken': 'refresh-9',
            'user': {'id': 'u1', 'email': 'wasvip2@example.com'},
          });
        }
        return const FakeResponse(204, null);
      });
      final billing = BillingRepository(apiClient: apiClient)..hasVip = true;
      final auth = AuthRepository(
        apiClient: apiClient,
        tokenStore: TokenStore(storage: store),
        billingRepository: billing,
      );
      await auth.register('wasvip2@example.com', 'password123');

      await auth.deleteAccount('password123');

      expect(billing.hasVip, isFalse);
    });
  });
}
