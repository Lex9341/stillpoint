import 'dart:developer' show log;

import 'package:dio/dio.dart';

import 'token_store.dart';

/// Override at build/run time with
/// `--dart-define=API_BASE_URL=http://10.0.2.2:3100` (Android emulator) or
/// your machine's LAN IP for a real device. Defaults to localhost, which is
/// correct for desktop/web dev against a locally running `platform-server`
/// (see `~/Projects/platform-server/README.md`).
const _defaultBaseUrl = 'http://localhost:3100';

/// Every request must identify which tenant project it belongs to. Set via
/// `--dart-define=PROJECT_API_KEY=<key>` using the key printed by
/// `npm run create-project -- flip-focus "Stillpoint"` in platform-server.
/// This key routes to a tenant, it is not a secret that needs hiding from a
/// distributed client binary (comparable to a Firebase/Supabase public
/// client key) - the real security boundary is the user's password + JWT.
const _defaultProjectApiKey = '';

/// Thin Dio wrapper that attaches the project key and access token to every
/// request and transparently refreshes the access token once on a 401
/// before giving up. Auth state itself lives in [TokenStore], not here, so
/// this has no dependency on AuthRepository.
class ApiClient {
  ApiClient({
    TokenStore? tokenStore,
    Dio? dio,
    String? baseUrl,
    String? projectApiKey,
  }) : _tokenStore = tokenStore ?? TokenStore.instance,
       isConfigured =
           dio != null ||
           baseUrl != null ||
           const bool.hasEnvironment('API_BASE_URL'),
       baseUrl =
           baseUrl ??
           const String.fromEnvironment(
             'API_BASE_URL',
             defaultValue: _defaultBaseUrl,
           ),
       projectApiKey =
           projectApiKey ??
           const String.fromEnvironment(
             'PROJECT_API_KEY',
             defaultValue: _defaultProjectApiKey,
           ) {
    _dio =
        dio ??
        Dio(
          BaseOptions(
            baseUrl: this.baseUrl,
            headers: {'X-Project-Key': this.projectApiKey},
          ),
        );
    _refreshDio = Dio(
      BaseOptions(
        baseUrl: this.baseUrl,
        headers: {'X-Project-Key': this.projectApiKey},
      ),
    );
    // Share the caller's transport (fake adapter in tests, real HTTP
    // otherwise) so refresh requests behave identically to other calls.
    _refreshDio.httpClientAdapter = _dio.httpClientAdapter;
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _tokenStore.readAccessToken();
          if (token != null) options.headers['Authorization'] = 'Bearer $token';
          handler.next(options);
        },
        onError: (error, handler) async {
          final alreadyRetried =
              error.requestOptions.extra['ffRetried'] == true;
          // Only treat a 401 as a sign that our token expired when the
          // request actually carried one. A 401 on an unauthenticated
          // request (e.g. wrong password on login/register, or a rejected
          // delete-account attempt) is an application-level refusal and must
          // not trigger a refresh - or worse, clear our still-valid tokens.
          final carriedToken =
              error.requestOptions.headers['Authorization'] != null;
          if (error.response?.statusCode == 401 &&
              !alreadyRetried &&
              carriedToken) {
            if (await _refresh()) {
              final options = error.requestOptions..extra['ffRetried'] = true;
              final token = await _tokenStore.readAccessToken();
              if (token != null) {
                options.headers['Authorization'] = 'Bearer $token';
              }
              try {
                handler.resolve(await _dio.fetch(options));
                return;
              } on Object {
                // Fall through and surface the original error below.
              }
            } else {
              await _tokenStore.clear();
              onSignedOut?.call();
            }
          }
          handler.next(error);
        },
      ),
    );
  }

  static final instance = ApiClient();

  /// False in builds made without `--dart-define=API_BASE_URL=...`: there is
  /// no backend to talk to, so accounts and sync are hidden and nothing is
  /// sent to the localhost default. VIP still works through Google Play.
  final bool isConfigured;

  final String baseUrl;
  final String projectApiKey;
  final TokenStore _tokenStore;
  late final Dio _dio;
  late final Dio _refreshDio;

  Dio get dio => _dio;

  /// Invoked whenever the stored tokens are cleared because a refresh failed
  /// (a 401 that could not be recovered). [AuthRepository] wires this up so
  /// the UI stops reporting "signed in" the moment the cookies are gone,
  /// instead of only finding out on the next launch.
  void Function()? onSignedOut;

  Future<bool>? _refreshInFlight;

  /// Dedupes concurrent refresh attempts (e.g. two requests getting a 401 at
  /// the same time): everyone shares a single in-flight token rotation, so
  /// the second caller can't race the first and clear freshly rotated
  /// tokens because it still holds the old refresh token.
  Future<bool> _refresh() {
    final inFlight = _refreshInFlight;
    if (inFlight != null) return inFlight;
    final future = _doRefresh();
    _refreshInFlight = future;
    future.whenComplete(() {
      if (identical(_refreshInFlight, future)) _refreshInFlight = null;
    });
    return future;
  }

  Future<bool> _doRefresh() async {
    final refreshToken = await _tokenStore.readRefreshToken();
    if (refreshToken == null) return false;
    try {
      final response = await _refreshDio.post<Map<String, dynamic>>(
        '/v1/auth/refresh',
        data: {'refreshToken': refreshToken},
      );
      final data = response.data;
      final accessToken = data?['accessToken'] as String?;
      final newRefreshToken = data?['refreshToken'] as String?;
      if (accessToken == null || newRefreshToken == null) {
        // Only report *whether* the fields were present - never the tokens
        // themselves, which are bearer credentials.
        log(
          'ApiClient._refresh: unexpected response shape '
          '(accessToken=${data?['accessToken'] != null}, '
          'refreshToken=${data?['refreshToken'] != null})',
          name: 'stillpoint',
        );
        return false;
      }
      await _tokenStore.saveAccessToken(accessToken);
      await _tokenStore.saveRefreshToken(newRefreshToken);
      return true;
    } on DioException catch (error) {
      // A grep-able failure marker without dumping request/response bodies
      // (which may echo the refresh token) into the log.
      log(
        'ApiClient._refresh failed: DioException '
        '${error.response?.statusCode}',
        name: 'stillpoint',
      );
      return false;
    } on Object catch (error) {
      log(
        'ApiClient._refresh failed: ${error.runtimeType}',
        name: 'stillpoint',
      );
      return false;
    }
  }
}
