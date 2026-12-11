import '../../l10n/formats/dates.dart';
import '../../models/rides/chat_message.dart';
import '../../models/rides/ride.dart';
import '../api_client.dart';
import '../api_envelope.dart';
import '_parsers.dart';

class RidesApi {
  const RidesApi(this._client);

  final ApiClient _client;

  Future<Ride> create({
    required String quoteId,
    required int vehicleTypeId,
    int? tierId,
    required String mode,
    required Map<String, Object?> pickup,
    required Map<String, Object?> dropoff,
    int seats = 1,
    DateTime? scheduledAt,
    Map<String, Object?>? options,
    required String paymentMethod,
    String? notes,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/rides',
      body: <String, Object?>{
        'quote_id': quoteId,
        'vehicle_type_id': vehicleTypeId,
        'tier_id': ?tierId,
        'mode': mode,
        'seats': seats,
        'pickup': pickup,
        'dropoff': dropoff,
        if (scheduledAt != null)
          'scheduled_at': GarajiDates.toIsoBaghdad(scheduledAt),
        'options': ?options,
        'payment_method': paymentMethod,
        'notes': ?notes,
      },
      parse: asMap,
    );
    return Ride.fromJson(res.data);
  }

  Future<List<Ride>> active() async {
    final res = await _client.get<List<Ride>>(
      '/rides/active',
      parse: (data) => asList(data, Ride.fromJson),
    );
    return res.data;
  }

  Future<Paginated<Ride>> list({String? status, int page = 1}) async {
    final res = await _client.get<List<Ride>>(
      '/rides',
      query: {'status': status, 'page': page},
      parse: (data) => asList(data, Ride.fromJson),
    );
    return Paginated(
      items: res.data,
      page: res.meta.pagination ??
          PageInfo(page: page, perPage: 25, total: res.data.length,
              hasMore: false,),
    );
  }

  Future<Ride> byId(int rideId) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/rides/$rideId',
      parse: asMap,
    );
    return Ride.fromJson(res.data);
  }

  Future<CaptainLocation> captainLocation(int rideId, {DateTime? since}) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/rides/$rideId/location',
      query: {if (since != null) 'since': GarajiDates.toIsoBaghdad(since)},
      parse: asMap,
    );
    return CaptainLocation.fromJson(res.data);
  }

  Future<Ride> cancel(int rideId, {int? reasonId, String? note}) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/rides/$rideId/cancel',
      body: <String, Object?>{'reason_id': ?reasonId, 'note': ?note},
      parse: asMap,
    );
    return Ride.fromJson(res.data);
  }

  Future<void> rate(int rideId, {required int stars, String? comment}) =>
      _client.post<void>(
        '/rides/$rideId/rate',
        body: <String, Object?>{'stars': stars, 'comment': ?comment},
        parse: asVoid,
      );

  Future<List<ChatMessage>> messages(int rideId, {int? afterId}) async {
    final res = await _client.get<List<ChatMessage>>(
      '/rides/$rideId/messages',
      query: {'after_id': afterId},
      parse: (data) => asList(data, ChatMessage.fromJson),
    );
    return res.data;
  }

  Future<ChatMessage> sendMessage(
    int rideId, {
    String? text,
    String? templateKey,
  }) async {
    assert(
      (text == null) != (templateKey == null),
      'أرسل نصاً أو قالباً، لا الاثنين',
    );
    final res = await _client.post<Map<String, dynamic>>(
      '/rides/$rideId/messages',
      body: <String, Object?>{'text': ?text, 'template_key': ?templateKey},
      parse: asMap,
    );
    return ChatMessage.fromJson(res.data);
  }
}
