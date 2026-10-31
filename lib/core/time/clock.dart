/// Where every timer in the toolkit gets "now" from.
///
/// Two clocks, on purpose:
/// * [monotonic] never jumps (it ignores the user changing the system time or
///   time zone) but restarts from zero with every process, so it can only
///   measure time inside the current process.
/// * [now] is wall-clock time. It survives process death and reboots, so it
///   is what gets persisted, but it jumps when the system clock is changed.
///
/// See [ElapsedTracker] for how the two are combined.
abstract class TimeSource {
  DateTime now();
  Duration monotonic();
}

class SystemTimeSource implements TimeSource {
  SystemTimeSource() : _stopwatch = Stopwatch()..start();

  final Stopwatch _stopwatch;

  @override
  DateTime now() => DateTime.now();

  @override
  Duration monotonic() => _stopwatch.elapsed;
}

/// Hand-driven clock for tests: [advance] moves both clocks, [jumpWall]
/// moves only the wall clock (a user changing the system time), and
/// [restartProcess] resets the monotonic clock like a new process would.
class FakeTimeSource implements TimeSource {
  FakeTimeSource(this._wall);

  DateTime _wall;
  Duration _mono = Duration.zero;

  @override
  DateTime now() => _wall;

  @override
  Duration monotonic() => _mono;

  void advance(Duration by) {
    _wall = _wall.add(by);
    _mono += by;
  }

  void jumpWall(Duration by) => _wall = _wall.add(by);

  void restartProcess() => _mono = Duration.zero;
}

/// Measures active (unpaused) time.
///
/// Time model:
/// * While the process lives, the running segment is measured with the
///   monotonic clock, so changing the system time or time zone has no effect
///   on a running timer.
/// * Only [accumulated] and [resumedAtWall] are persisted. After process
///   death, [rebase] converts the wall-clock time that passed while the app
///   was dead into accumulated time (never negative: if the clock was moved
///   backwards meanwhile, that segment counts as zero rather than undoing
///   progress), then switches back to the monotonic clock.
/// * Consequence: a clock change while the process is dead shifts the
///   result by that change; a clock change while it lives doesn't.
class ElapsedTracker {
  ElapsedTracker({Duration accumulated = Duration.zero, this.resumedAtWall})
    : _accumulated = accumulated; // ignore: prefer_initializing_formals

  Duration _accumulated;

  /// Wall-clock start of the running segment; null while paused.
  DateTime? resumedAtWall;

  /// Monotonic start of the running segment, valid only in this process.
  Duration? _resumedAtMono;

  bool get isRunning => resumedAtWall != null;
  Duration get accumulated => _accumulated;

  Duration elapsed(TimeSource time) {
    final wallStart = resumedAtWall;
    if (wallStart == null) return _accumulated;
    final monoStart = _resumedAtMono;
    final segment = monoStart != null
        ? time.monotonic() - monoStart
        : time.now().difference(wallStart);
    return segment.isNegative ? _accumulated : _accumulated + segment;
  }

  void start(TimeSource time) {
    if (isRunning) return;
    resumedAtWall = time.now();
    _resumedAtMono = time.monotonic();
  }

  void pause(TimeSource time) {
    if (!isRunning) return;
    _accumulated = elapsed(time);
    resumedAtWall = null;
    _resumedAtMono = null;
  }

  /// Sets the elapsed time, keeping the running/paused state.
  void set(Duration value, TimeSource time) {
    final running = isRunning;
    _accumulated = value.isNegative ? Duration.zero : value;
    resumedAtWall = null;
    _resumedAtMono = null;
    if (running) start(time);
  }

  /// After a restore: folds the time spent while the process was dead into
  /// [accumulated] and continues on the monotonic clock.
  void rebase(TimeSource time) {
    if (!isRunning || _resumedAtMono != null) return;
    _accumulated = elapsed(time);
    resumedAtWall = time.now();
    _resumedAtMono = time.monotonic();
  }

  Map<String, dynamic> toJson() => {
    'accumulatedMs': _accumulated.inMilliseconds,
    if (resumedAtWall != null)
      'resumedAt': resumedAtWall!.toUtc().toIso8601String(),
  };

  factory ElapsedTracker.fromJson(Map<String, dynamic> json) {
    final ms = json['accumulatedMs'];
    final resumed = json['resumedAt'];
    return ElapsedTracker(
      accumulated: Duration(milliseconds: ms is int && ms > 0 ? ms : 0),
      resumedAtWall: resumed is String ? DateTime.tryParse(resumed) : null,
    );
  }
}
