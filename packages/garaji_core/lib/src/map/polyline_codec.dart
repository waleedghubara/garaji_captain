import 'package:google_polyline_algorithm/google_polyline_algorithm.dart'
    as google;
import 'package:latlong2/latlong.dart';

class PolylineCodec {
  const PolylineCodec._();

  static const int precision = 5;

  static List<LatLng> decode(String? encoded) {
    if (encoded == null || encoded.isEmpty) return const [];

    try {
      return google
          .decodePolyline(encoded, accuracyExponent: precision)
          .map((pair) => LatLng(pair[0].toDouble(), pair[1].toDouble()))
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  static String encode(List<LatLng> points) => google.encodePolyline(
        points.map((p) => [p.latitude, p.longitude]).toList(),
        accuracyExponent: precision,
      );
}
