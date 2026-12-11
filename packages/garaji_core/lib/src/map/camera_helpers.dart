import 'package:flutter/widgets.dart';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../location/iraq_bounds.dart';

class CameraHelpers {
  const CameraHelpers._();

  static const EdgeInsets defaultPadding = EdgeInsets.all(56);

  static void fitPoints(
    MapController controller,
    List<LatLng> points, {
    EdgeInsets padding = defaultPadding,
    double singlePointZoom = 15,
    double maxZoom = 17,
  }) {
    if (points.isEmpty) {
      controller.move(IraqBounds.center, 6);
      return;
    }

    if (points.length == 1) {
      controller.move(points.first, singlePointZoom);
      return;
    }

    final bounds = LatLngBounds.fromPoints(points);
    controller.fitCamera(
      CameraFit.bounds(
        bounds: bounds,
        padding: padding,
        maxZoom: maxZoom,
      ),
    );
  }

  static LatLng centerOf(List<LatLng> points) {
    if (points.isEmpty) return IraqBounds.center;
    if (points.length == 1) return points.first;

    var lat = 0.0;
    var lng = 0.0;
    for (final point in points) {
      lat += point.latitude;
      lng += point.longitude;
    }

    return LatLng(lat / points.length, lng / points.length);
  }
}
