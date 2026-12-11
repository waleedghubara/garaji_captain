import 'dart:async';

import 'package:garaji_core/garaji_core.dart';

import 'presence_service.dart';
import 'presence_upload_policy.dart';

class IosPresenceService implements PresenceService {
  IosPresenceService({
    required Stream<LocationPoint> Function() positions,
    required Future<LocationAck> Function(List<LocationPoint>, int?) push,
    LocationBatcher? batcher,
    DateTime Function()? clock,
  })  : _fixedBatcher = batcher,
        _batcher = batcher ?? LocationBatcher(),
        // ignore: prefer_initializing_formals
        _positions = positions,
        // ignore: prefer_initializing_formals
        _push = push,
        _clock = clock ?? (() => DateTime.now().toUtc());

  final Stream<LocationPoint> Function() _positions;
  final Future<LocationAck> Function(List<LocationPoint>, int?) _push;
  final LocationBatcher? _fixedBatcher;
  LocationBatcher _batcher;
  final DateTime Function() _clock;

  final _events = StreamController<PresenceEvent>.broadcast();

  StreamSubscription<LocationPoint>? _subscription;
  Timer? _ticker;

  bool _running = false;
  bool _uploading = false;
  int _failures = 0;
  DateTime? _nextAttemptAt;
  DateTime? _lastSentAt;
  String? _lastError;
  String? _mode;
  int? _tripId;

  @override
  Stream<PresenceEvent> get events => _events.stream;

  @override
  Future<void> start(PresenceConfig config) async {
    if (_running) return;
    _running = true;
    _mode = config.mode;
    _tripId = config.tripId;

    _batcher = _fixedBatcher ?? LocationBatcher(thresholds: config.thresholds);
    _batcher.setMode(
      config.tripId != null ? BatcherMode.onTrip : BatcherMode.idle,
    );

    _failures = 0;
    _nextAttemptAt = null;
    _lastSentAt = null;
    _lastError = null;

    _subscription = _positions().listen(
      (point) => unawaited(_consider(_batcher.onFix(point))),
      onError: (Object error) => _emit(
        PresenceEventType.error,
        errorCode: 'LOCATION_STREAM',
      ),
    );

    _ticker = Timer.periodic(
      const Duration(seconds: 1),
      (_) => unawaited(_consider(_batcher.tick(_clock()))),
    );

    _emit(PresenceEventType.started);
  }

  @override
  Future<void> stop() => _shutdown(reason: 'user');

  @override
  Future<void> updateTrip(int? tripId) async {
    _tripId = tripId;
    _batcher.setMode(tripId != null ? BatcherMode.onTrip : BatcherMode.idle);
  }

  @override
  Future<PresenceStatus> status() async => PresenceStatus(
        running: _running,
        mode: _mode,
        tripId: _tripId,
        lastSentAt: _lastSentAt,
        lastError: _lastError,
        queued: _batcher.pendingCount,
      );

  Future<void> _consider(BatcherDecision decision) async {
    if (!decision.flush || _uploading || !_running) return;

    final now = _clock();
    final next = _nextAttemptAt;
    if (next != null && now.isBefore(next)) return;

    _uploading = true;
    try {
      final ack = await _push(decision.batch, _tripId);
      if (!_running) return;
      _failures = 0;
      _nextAttemptAt = null;
      _batcher.onUploaded(decision.batch, _clock());
      _lastSentAt = _clock();
      _lastError = null;

      if (ack.shouldStopService) {
        _emit(PresenceEventType.forcedOffline);
        await _shutdown(reason: 'forced_offline');
        return;
      }

      _emit(PresenceEventType.sent, mode: ack.mode.value);
    } catch (error) {
      if (_running || PresenceUploadPolicy.classify(error) ==
          UploadOutcome.authLost) {
        await _handleFailure(error, decision);
      }
    } finally {
      _uploading = false;
    }
  }

  Future<void> _handleFailure(Object error, BatcherDecision decision) async {
    final now = _clock();

    switch (PresenceUploadPolicy.classify(error)) {
      case UploadOutcome.authLost:
        _emit(PresenceEventType.authLost, httpStatus: 401);
        await _shutdown(reason: 'auth_lost');

      case UploadOutcome.dropBatch:
        _batcher.dropBatch(decision.batch, now);
        _failures = 0;
        _emit(PresenceEventType.error, errorCode: 'BATCH_REJECTED');

      case UploadOutcome.retry:
      case UploadOutcome.accepted:
        _failures++;
        _nextAttemptAt = now.add(PresenceUploadPolicy.backoff(_failures));
        _batcher.onUploadFailed(now);
        _lastError = 'network';
        _emit(PresenceEventType.error, errorCode: 'NETWORK');
    }
  }

  Future<void> _shutdown({required String reason}) async {
    if (!_running) return;
    _running = false;

    _ticker?.cancel();
    _ticker = null;
    await _subscription?.cancel();
    _subscription = null;

    _emit(PresenceEventType.stopped, errorCode: reason);
  }

  void _emit(
    PresenceEventType type, {
    String? errorCode,
    int? httpStatus,
    String? mode,
  }) {
    if (_events.isClosed) return;
    _events.add(
      PresenceEvent(
        type: type,
        at: _clock(),
        errorCode: errorCode,
        httpStatus: httpStatus,
        mode: mode,
      ),
    );
  }

  Future<void> debugTick(DateTime now) => _consider(_batcher.tick(now));

  @override
  Future<void> dispose() async {
    await _shutdown(reason: 'dispose');
    await _events.close();
  }
}
