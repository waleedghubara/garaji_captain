import 'dart:collection';

import '../models/captain/captain_models.dart';
import 'geo_utils.dart';

enum BatcherMode {
  idle,

  onTrip,
}

class BatcherThresholds {
  const BatcherThresholds({
    this.idleInterval = const Duration(seconds: 15),
    this.idleDistanceMeters = 100,
    this.tripInterval = const Duration(seconds: 5),
    this.idleMaxAccuracyMeters = 100,
    this.maxBatch = 50,
    this.maxQueue = 300,
    this.maxAge = const Duration(minutes: 5),
  });

  final Duration idleInterval;
  final double idleDistanceMeters;
  final Duration tripInterval;

  final double idleMaxAccuracyMeters;

  final int maxBatch;

  final int maxQueue;

  final Duration maxAge;
}

class BatcherDecision {
  const BatcherDecision({required this.flush, required this.batch});

  const BatcherDecision.hold() : flush = false, batch = const [];

  final bool flush;

  final List<LocationPoint> batch;
}

class LocationBatcher {
  LocationBatcher({
    this.thresholds = const BatcherThresholds(),
    BatcherMode mode = BatcherMode.idle,
  }) {
    _mode = mode;
  }

  final BatcherThresholds thresholds;
  final Queue<LocationPoint> _pending = Queue<LocationPoint>();

  BatcherMode _mode = BatcherMode.idle;

  LocationPoint? _lastSent;
  DateTime? _lastFlushAt;

  BatcherMode get mode => _mode;
  bool get inTrip => _mode == BatcherMode.onTrip;
  int get pendingCount => _pending.length;
  List<LocationPoint> get pending => List.unmodifiable(_pending);
  LocationPoint? get lastSent => _lastSent;

  void setMode(BatcherMode mode) {
    if (_mode == mode) return;
    _mode = mode;
    _lastFlushAt = null;
  }

  BatcherDecision onFix(LocationPoint point, {DateTime? now}) {
    final at = now ?? point.recordedAt;

    final accuracy = point.accuracy;
    if (!inTrip &&
        accuracy != null &&
        accuracy > thresholds.idleMaxAccuracyMeters) {
      return const BatcherDecision.hold();
    }

    if (inTrip) {
      _pending.add(point);
      while (_pending.length > thresholds.maxQueue) {
        _pending.removeFirst();
      }
    } else {
      _pending
        ..clear()
        ..add(point);
    }

    return _decide(at, point);
  }

  BatcherDecision tick(DateTime now) =>
      _decide(now, _pending.isEmpty ? null : _pending.last);

  BatcherDecision _decide(DateTime now, LocationPoint? latest) {
    if (_pending.isEmpty) return const BatcherDecision.hold();

    if (!_shouldFlush(now, latest)) return const BatcherDecision.hold();

    _prune(now);
    if (_pending.isEmpty) return const BatcherDecision.hold();

    return BatcherDecision(
      flush: true,
      batch: _pending.take(thresholds.maxBatch).toList(growable: false),
    );
  }

  bool _shouldFlush(DateTime now, LocationPoint? latest) {
    final since = _lastFlushAt;
    if (since == null) return true;

    final interval = inTrip ? thresholds.tripInterval : thresholds.idleInterval;
    if (now.difference(since) >= interval) return true;

    if (inTrip || latest == null) return false;

    final reference = _lastSent;
    if (reference == null) return false;

    return haversineMeters(
          reference.lat,
          reference.lng,
          latest.lat,
          latest.lng,
        ) >=
        thresholds.idleDistanceMeters;
  }

  void onUploaded(List<LocationPoint> batch, DateTime now) {
    for (var i = 0; i < batch.length && _pending.isNotEmpty; i++) {
      _pending.removeFirst();
    }
    _lastFlushAt = now;
    if (batch.isNotEmpty) _lastSent = batch.last;
  }

  void onUploadFailed(DateTime now) => _prune(now);

  void dropBatch(List<LocationPoint> batch, DateTime now) {
    for (var i = 0; i < batch.length && _pending.isNotEmpty; i++) {
      _pending.removeFirst();
    }
    _lastFlushAt = now;
  }

  void _prune(DateTime now) {
    while (_pending.isNotEmpty &&
        now.difference(_pending.first.recordedAt) > thresholds.maxAge) {
      _pending.removeFirst();
    }
  }

  void clear() {
    _pending.clear();
    _lastSent = null;
    _lastFlushAt = null;
  }
}
