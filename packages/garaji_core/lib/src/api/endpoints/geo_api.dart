import '../../models/common/refs.dart';
import '../../models/config/config.dart';
import '../../models/geo/geo.dart';
import '../api_client.dart';
import '_parsers.dart';

class GeoApi {
  const GeoApi(this._client);

  final ApiClient _client;

  Future<List<Governorate>> governorates() async {
    final res = await _client.get<List<Governorate>>(
      '/geo/governorates',
      parse: (data) => asList(data, Governorate.fromJson),
    );
    return res.data;
  }

  Future<GovernorateResolve> resolve({
    required double lat,
    required double lng,
  }) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/geo/resolve',
      query: {'lat': lat, 'lng': lng},
      parse: asMap,
    );
    return GovernorateResolve.fromJson(res.data);
  }

  Future<ReverseGeocode> reverse({
    required double lat,
    required double lng,
  }) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/geo/reverse',
      query: {'lat': lat, 'lng': lng},
      parse: asMap,
    );
    return ReverseGeocode.fromJson(res.data);
  }

  Future<List<PlaceResult>> search({
    required String query,
    double? lat,
    double? lng,
    int? limit,
  }) async {
    final res = await _client.get<List<PlaceResult>>(
      '/geo/search',
      query: {'q': query, 'lat': lat, 'lng': lng, 'limit': limit},
      parse: (data) => asList(data, PlaceResult.fromJson),
    );
    return res.data;
  }

  Future<RouteInfo> route({
    required double fromLat,
    required double fromLng,
    required double toLat,
    required double toLng,
  }) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/geo/route',
      query: {
        'from_lat': fromLat,
        'from_lng': fromLng,
        'to_lat': toLat,
        'to_lng': toLng,
      },
      parse: asMap,
    );
    return RouteInfo.fromJson(res.data);
  }
}
