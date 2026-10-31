import '../local/session_local_storage.dart';
import '../models/focus_session.dart';
import '../models/timer_session.dart';
import '../network/api_client.dart';
import '../network/token_store.dart';
import 'session_repository.dart';

const _timerCollection = 'timer_sessions';
const _focusCollection = 'focus_sessions';

String _collectionFor(SessionType type) =>
    type == SessionType.focus ? _focusCollection : _timerCollection;

/// Best-effort mirror of local sessions to platform-server's generic
/// `/v1/data/:collection` sync store when signed in. Every method here
/// swallows its own failures: the local save/delete already succeeded and
/// remains the source of truth offline, so a sync failure is not surfaced to
/// the user - it's simply retried on the next sync, including the one kicked
/// off at app startup.
class SyncRepository {
  SyncRepository({
    ApiClient? apiClient,
    TokenStore? tokenStore,
    SessionRepository? sessionRepository,
  }) : _apiClient = apiClient ?? ApiClient.instance,
       _tokenStore = tokenStore ?? TokenStore.instance,
       _sessionRepository = sessionRepository ?? SessionRepository.instance;

  static final instance = SyncRepository();

  final ApiClient _apiClient;
  final TokenStore _tokenStore;
  final SessionRepository _sessionRepository;
  final SessionLocalStorage _storage = SessionLocalStorage();

  /// Guards against overlapping sync runs (startup + a manual re-login), so
  /// two concurrent pulls can't interleave into a merged mess.
  bool _syncing = false;

  Future<bool> get _isSignedIn async =>
      (await _tokenStore.readRefreshToken()) != null;

  /// Call right after a successful sign-in/register (and at app startup when
  /// already signed in): pushes any pending deletes, uploads local history,
  /// then pulls down and merges anything only on the server (e.g. sessions
  /// from another device already using this account).
  Future<void> syncAfterSignIn() async {
    if (_syncing) return;
    _syncing = true;
    try {
      await _pushPendingDeletes();
      final timers = await _sessionRepository.getTimerSessions();
      final focuses = await _sessionRepository.getFocusSessions();
      await _apiClient.dio.post<void>(
        '/v1/data/$_timerCollection/bulk',
        data: {'items': timers.map((s) => s.toJson()).toList()},
      );
      await _apiClient.dio.post<void>(
        '/v1/data/$_focusCollection/bulk',
        data: {'items': focuses.map((s) => s.toJson()).toList()},
      );
      await _pullAndMerge();
    } on Object {
      // Best-effort; local data is unaffected either way. A failed sync is
      // retried on the next syncAfterSignIn or app startup.
    } finally {
      _syncing = false;
    }
  }

  Future<void> pushTimerSession(TimerSession session) async {
    if (!await _isSignedIn) return;
    try {
      await _apiClient.dio.post<void>(
        '/v1/data/$_timerCollection',
        data: session.toJson(),
      );
    } on Object {
      // Best-effort; will be retried by the next syncAfterSignIn.
    }
  }

  Future<void> pushFocusSession(FocusSession session) async {
    if (!await _isSignedIn) return;
    try {
      await _apiClient.dio.post<void>(
        '/v1/data/$_focusCollection',
        data: session.toJson(),
      );
    } on Object {
      // Best-effort; will be retried by the next syncAfterSignIn.
    }
  }

  Future<void> pushDeletedSession(String id, SessionType type) async {
    if (!await _isSignedIn) return;
    try {
      await _apiClient.dio.delete<void>('/v1/data/${_collectionFor(type)}/$id');
      await _forgetDeleted(id);
    } on Object {
      // Server didn't get the delete; remember it so a later pull doesn't
      // resurrect the session and a later sync can push the delete again.
      await _rememberDeleted(id);
    }
  }

  Future<void> _rememberDeleted(String id) async {
    final ids = await _storage.readDeletedIds();
    if (!ids.contains(id)) await _storage.addDeletedId(id);
  }

  Future<void> _forgetDeleted(String id) async {
    if ((await _storage.readDeletedIds()).contains(id)) {
      await _storage.removeDeletedId(id);
    }
  }

  /// Retries the deletes that didn't reach the server. The tombstone only
  /// stores an id (not the collection), so both collections are deleted -
  /// idempotent: a 404/204 for an already-missing record is fine.
  Future<void> _pushPendingDeletes() async {
    for (final id in await _storage.readDeletedIds()) {
      try {
        await _apiClient.dio.delete<void>('/v1/data/$_timerCollection/$id');
        await _apiClient.dio.delete<void>('/v1/data/$_focusCollection/$id');
        await _forgetDeleted(id);
      } on Object {
        // Transient failure - leave the tombstone for the next sync.
      }
    }
  }

  Future<void> _pullAndMerge() async {
    final pendingDeletes = (await _storage.readDeletedIds()).toSet();
    final localTimerIds = (await _sessionRepository.getTimerSessions())
        .map((s) => s.id)
        .toSet();
    final localFocusIds = (await _sessionRepository.getFocusSessions())
        .map((s) => s.id)
        .toSet();

    final timerRecords = await _fetchRecords(_timerCollection);
    for (final json in timerRecords) {
      final id = json['id'];
      if (id is! String ||
          localTimerIds.contains(id) ||
          pendingDeletes.contains(id)) {
        continue;
      }
      final session = SessionRepository.tryParseTimerSession(json);
      if (session == null) continue; // Skip malformed records, keep merging.
      await _sessionRepository.saveTimerSession(session, mirrorToServer: false);
    }

    final focusRecords = await _fetchRecords(_focusCollection);
    for (final json in focusRecords) {
      final id = json['id'];
      if (id is! String ||
          localFocusIds.contains(id) ||
          pendingDeletes.contains(id)) {
        continue;
      }
      final session = SessionRepository.tryParseFocusSession(json);
      if (session == null) continue; // Skip malformed records, keep merging.
      await _sessionRepository.saveFocusSession(session, mirrorToServer: false);
    }
  }

  Future<List<Map<String, dynamic>>> _fetchRecords(String collection) async {
    final response = await _apiClient.dio.get<Map<String, dynamic>>(
      '/v1/data/$collection',
    );
    final records = response.data?['records'];
    if (records is! List) return const [];
    return records.whereType<Map<String, dynamic>>().toList();
  }
}
