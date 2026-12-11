import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class IraqBounds {
  const IraqBounds._();

  static const double south = 29.0;
  static const double west = 38.7;
  static const double north = 37.5;
  static const double east = 48.7;

  static const LatLng center = LatLng(33.3152, 44.3661);

  static final LatLngBounds bounds = LatLngBounds(
    const LatLng(south, west),
    const LatLng(north, east),
  );

  static bool contains(double lat, double lng) =>
      lat >= south && lat <= north && lng >= west && lng <= east;

  static CameraConstraint get cameraConstraint =>
      CameraConstraint.contain(bounds: bounds);
}
