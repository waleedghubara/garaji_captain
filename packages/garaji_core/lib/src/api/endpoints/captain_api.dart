import '../../models/captain/captain_models.dart';
import '../../models/rides/ride.dart';
import '../api_client.dart';
import '../api_envelope.dart';
import '../multipart.dart';
import '_parsers.dart';

class CaptainApi {
  const CaptainApi(this._client);

  final ApiClient _client;

  Future<CaptainStatus> status() async {
    final res = await _client.get<Map<String, dynamic>>(
      '/captain/status',
      parse: asMap,
    );
    return CaptainStatus.fromJson(res.data);
  }

  Future<CaptainPresence> setStatus({
    required String mode,
    int? vehicleId,
    int? seatsFromGovernorateId,
    int? seatsToGovernorateId,
    int? seatsOffered,
    bool? frontSeatOffered,
    String? appVersion,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/captain/status',
      body: <String, Object?>{
        'mode': mode,
        'vehicle_id': ?vehicleId,
        if (seatsFromGovernorateId != null && seatsToGovernorateId != null)
          'seats_route': {
            'from_governorate_id': seatsFromGovernorateId,
            'to_governorate_id': seatsToGovernorateId,
          },
        'seats_offered': ?seatsOffered,
        'front_seat_offered': ?frontSeatOffered,
        'app_version': ?appVersion,
      },
      parse: asMap,
    );
    return CaptainPresence.fromJson(res.data);
  }

  Future<SeatRoutePrice> seatPrice({
    required int fromGovernorateId,
    required int toGovernorateId,
  }) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/captain/seat-price',
      query: {
        'from_governorate_id': fromGovernorateId,
        'to_governorate_id': toGovernorateId,
      },
      parse: asMap,
    );
    return SeatRoutePrice.fromJson(res.data);
  }

  Future<LocationAck> pushLocation({
    required List<LocationPoint> points,
    int? tripId,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/captain/location',
      body: <String, Object?>{
        'points': points.map((p) => p.toJson()).toList(),
        'trip_id': ?tripId,
      },
      parse: asMap,
    );
    return LocationAck.fromJson(res.data);
  }

  Future<List<Offer>> offers() async {
    final res = await _client.get<List<Offer>>(
      '/captain/offers',
      parse: (data) => asList(data, Offer.fromJson),
    );
    return res.data;
  }

  Future<AcceptResult> acceptOffer(int offerId) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/captain/offers/$offerId/accept',
      parse: asMap,
    );
    final data = res.data;
    return AcceptResult(
      trip: CaptainTrip.fromJson(asMap(data['trip'])),
      ride: Ride.fromJson(asMap(data['ride'])),
    );
  }

  Future<void> rejectOffer(int offerId) => _client.post<void>(
        '/captain/offers/$offerId/reject',
        parse: asVoid,
      );

  Future<List<CaptainTrip>> activeTrips() async {
    final res = await _client.get<List<CaptainTrip>>(
      '/captain/trips/active',
      parse: (data) => asList(data, CaptainTrip.fromJson),
    );
    return res.data;
  }

  Future<Paginated<CaptainTrip>> trips({String? status, int page = 1}) async {
    final res = await _client.get<List<CaptainTrip>>(
      '/captain/trips',
      query: {'status': status, 'page': page},
      parse: (data) => asList(data, CaptainTrip.fromJson),
    );
    return Paginated(
      items: res.data,
      page: res.meta.pagination ??
          PageInfo(page: page, perPage: 25, total: res.data.length,
              hasMore: false,),
    );
  }

  Future<CaptainTrip> tripById(int tripId) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/captain/trips/$tripId',
      parse: asMap,
    );
    return CaptainTrip.fromJson(res.data);
  }

  Future<List<Ride>> schedule() async {
    final res = await _client.get<List<Ride>>(
      '/captain/schedule',
      parse: (data) => asList(data, Ride.fromJson),
    );
    return res.data;
  }

  Future<CaptainTrip> depart(int tripId) => _trip('$tripId/depart');

  Future<CaptainTrip> start(int tripId) => _trip('$tripId/start');

  Future<CaptainTrip> complete(int tripId) => _trip('$tripId/complete');

  Future<CaptainTrip> cancelTrip(
    int tripId, {
    required int reasonId,
    String? note,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/captain/trips/$tripId/cancel',
      body: <String, Object?>{'reason_id': reasonId, 'note': ?note},
      parse: asMap,
    );
    return CaptainTrip.fromJson(res.data);
  }

  Future<CaptainTrip> updateRideStatus(
    int tripId,
    int rideId, {
    required String status,
    double? lat,
    double? lng,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/captain/trips/$tripId/rides/$rideId/status',
      body: <String, Object?>{'status': status, 'lat': ?lat, 'lng': ?lng},
      parse: asMap,
    );
    return CaptainTrip.fromJson(res.data);
  }

  Future<void> rateRider(
    int tripId,
    int rideId, {
    required int stars,
    String? comment,
  }) =>
      _client.post<void>(
        '/captain/trips/$tripId/rides/$rideId/rate',
        body: <String, Object?>{'stars': stars, 'comment': ?comment},
        parse: asVoid,
      );

  Future<List<Vehicle>> vehicles() async {
    final res = await _client.get<List<Vehicle>>(
      '/captain/vehicles',
      parse: (data) => asList(data, Vehicle.fromJson),
    );
    return res.data;
  }

  Future<Vehicle> createVehicle({
    required Map<String, Object?> fields,
    required Map<String, String?> images,
  }) async {
    final builder = MultipartBuilder()..fields(fields);
    images.forEach(builder.file);
    final res = await _client.upload<Map<String, dynamic>>(
      '/captain/vehicles',
      form: builder.build(),
      parse: asMap,
    );
    return Vehicle.fromJson(res.data);
  }

  Future<Vehicle> updateVehicle(
    int vehicleId, {
    required Map<String, Object?> fields,
    Map<String, String?> images = const {},
  }) async {
    final builder = MultipartBuilder()..fields(fields);
    images.forEach(builder.file);
    final res = await _client.upload<Map<String, dynamic>>(
      '/captain/vehicles/$vehicleId',
      form: builder.build(),
      method: 'PATCH',
      parse: asMap,
    );
    return Vehicle.fromJson(res.data);
  }

  Future<void> deleteVehicle(int vehicleId) =>
      _client.delete<void>('/captain/vehicles/$vehicleId', parse: asVoid);

  Future<void> uploadDocument({
    required String type,
    required String filePath,
  }) async {
    final form = (MultipartBuilder()
          ..field('type', type)
          ..file('file', filePath))
        .build();
    await _client.upload<void>(
      '/captain/documents',
      form: form,
      parse: asVoid,
    );
  }

  Future<CaptainStats> stats({String period = 'week'}) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/captain/stats',
      query: {'period': period},
      parse: asMap,
    );
    return CaptainStats.fromJson(res.data);
  }

  Future<CaptainTrip> _trip(String suffix) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/captain/trips/$suffix',
      parse: asMap,
    );
    return CaptainTrip.fromJson(res.data);
  }
}

class AcceptResult {
  const AcceptResult({required this.trip, required this.ride});

  final CaptainTrip trip;
  final Ride ride;
}
