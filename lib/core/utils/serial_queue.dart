import 'dart:async';

/// Runs submitted operations one at a time in submission order.
///
/// The first submitted operation starts immediately, with the same async
/// timing as calling it directly; later ones wait their turn. This matters
/// when an operation is a read-modify-write cycle that must never interleave
/// with another (for example two callers both reading the old value and the
/// second silently overwriting the first's change).
///
/// Errors do not poison the queue: each caller only observes the outcome of
/// its own operation, and the next queued operation still runs.
class SerialQueue {
  bool _busy = false;
  final _pending = <_QueuedOp>[];

  Future<void> run(Future<void> Function() operation) {
    final result = Completer<void>();
    if (!_busy) {
      _busy = true;
      unawaited(_execute(operation, result));
    } else {
      _pending.add(_QueuedOp(operation, result));
    }
    return result.future;
  }

  Future<void> _execute(
    Future<void> Function() operation,
    Completer<void> result,
  ) async {
    try {
      await operation();
      result.complete();
    } on Object catch (error, stackTrace) {
      result.completeError(error, stackTrace);
    }
    _release();
  }

  void _release() {
    if (_pending.isEmpty) {
      _busy = false;
      return;
    }
    final next = _pending.removeAt(0);
    unawaited(_execute(next.operation, next.result));
  }
}

class _QueuedOp {
  _QueuedOp(this.operation, this.result);
  final Future<void> Function() operation;
  final Completer<void> result;
}
