library;

import 'dart:math' as math;

const double _earthRadiusMeters = 6371000;

double _toRadians(double degrees) => degrees * math.pi / 180;

double _toDegrees(double radians) => radians * 180 / math.pi;

double haversineMeters(
  double fromLat,
  double fromLng,
  double toLat,
  double toLng,
) {
  final dLat = _toRadians(toLat - fromLat);
  final dLng = _toRadians(toLng - fromLng);
  final lat1 = _toRadians(fromLat);
  final lat2 = _toRadians(toLat);

  final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(lat1) * math.cos(lat2) * math.sin(dLng / 2) * math.sin(dLng / 2);

  return 2 * _earthRadiusMeters * math.asin(math.min(1, math.sqrt(a)));
}

double bearingDeg(
  double fromLat,
  double fromLng,
  double toLat,
  double toLng,
) {
  final lat1 = _toRadians(fromLat);
  final lat2 = _toRadians(toLat);
  final dLng = _toRadians(toLng - fromLng);

  final y = math.sin(dLng) * math.cos(lat2);
  final x = math.cos(lat1) * math.sin(lat2) -
      math.sin(lat1) * math.cos(lat2) * math.cos(dLng);

  return (_toDegrees(math.atan2(y, x)) + 360) % 360;
}
