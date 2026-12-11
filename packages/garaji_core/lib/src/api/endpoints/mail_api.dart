import '../../models/mail/mail.dart';
import '../api_client.dart';
import '../api_envelope.dart';
import '_parsers.dart';

class MailApi {
  const MailApi(this._client);

  final ApiClient _client;

  Future<MailQuote> quote({
    required double pickupLat,
    required double pickupLng,
    required double dropoffLat,
    required double dropoffLng,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/mail/quote',
      body: {
        'pickup': {'lat': pickupLat, 'lng': pickupLng},
        'dropoff': {'lat': dropoffLat, 'lng': dropoffLng},
      },
      parse: asMap,
    );
    return MailQuote.fromJson(res.data);
  }

  Future<MailRequest> create(Map<String, Object?> body) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/mail/requests',
      body: body,
      parse: asMap,
    );
    return MailRequest.fromJson(res.data);
  }

  Future<Paginated<MailRequest>> list({
    required String role,
    String? status,
    int page = 1,
  }) async {
    final res = await _client.get<List<MailRequest>>(
      '/mail/requests',
      query: {'role': role, 'status': status, 'page': page},
      parse: (data) => asList(data, MailRequest.fromJson),
    );
    return Paginated(
      items: res.data,
      page: res.meta.pagination ??
          PageInfo(page: page, perPage: 25, total: res.data.length,
              hasMore: false,),
    );
  }

  Future<MailRequest> byId(int id) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/mail/requests/$id',
      parse: asMap,
    );
    return MailRequest.fromJson(res.data);
  }

  Future<MailRequest> cancel(int id, {int? reasonId, String? note}) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/mail/requests/$id/cancel',
      body: <String, Object?>{'reason_id': ?reasonId, 'note': ?note},
      parse: asMap,
    );
    return MailRequest.fromJson(res.data);
  }

  Future<List<MailRequest>> available() async {
    final res = await _client.get<List<MailRequest>>(
      '/mail/available',
      parse: (data) => asList(data, MailRequest.fromJson),
    );
    return res.data;
  }

  Future<MailRequest> accept(int id) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/mail/requests/$id/accept',
      parse: asMap,
    );
    return MailRequest.fromJson(res.data);
  }

  Future<MailRequest> updateStatus(
    int id, {
    required String status,
    double? lat,
    double? lng,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/mail/requests/$id/status',
      body: <String, Object?>{'status': status, 'lat': ?lat, 'lng': ?lng},
      parse: asMap,
    );
    return MailRequest.fromJson(res.data);
  }

  Future<MailRequest> verify(int id, String code) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/mail/requests/$id/verify',
      body: {'code': code},
      parse: asMap,
    );
    return MailRequest.fromJson(res.data);
  }
}
