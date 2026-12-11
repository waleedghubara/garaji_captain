import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

typedef LastKnownPoint = Future<GeoPoint?> Function();

final lastKnownPointProvider = Provider<LastKnownPoint>((ref) {
  final service = LocationService();
  return () async {
    final position = await service.lastKnownPosition();
    return position == null
        ? null
        : GeoPoint(lat: position.latitude, lng: position.longitude);
  };
});
