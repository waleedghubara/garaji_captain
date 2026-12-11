import '../../models/support/support.dart';
import '../api_client.dart';
import '../api_envelope.dart';
import '_parsers.dart';

class SupportApi {
  const SupportApi(this._client);

  final ApiClient _client;

  Future<Paginated<SupportTicket>> tickets({int page = 1}) async {
    final res = await _client.get<List<SupportTicket>>(
      '/support/tickets',
      query: {'page': page},
      parse: (data) => asList(data, SupportTicket.fromJson),
    );
    return Paginated(
      items: res.data,
      page: res.meta.pagination ??
          PageInfo(page: page, perPage: 25, total: res.data.length,
              hasMore: false,),
    );
  }

  Future<SupportTicket> ticket(int id) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/support/tickets/$id',
      parse: asMap,
    );
    return SupportTicket.fromJson(res.data);
  }

  Future<SupportTicket> create({
    required String category,
    required String subject,
    required String description,
    int? rideId,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/support/tickets',
      body: <String, Object?>{
        'category': category,
        'subject': subject,
        'description': description,
        'ride_id': ?rideId,
      },
      parse: asMap,
    );
    return SupportTicket.fromJson(res.data);
  }

  Future<SupportReply> reply(int ticketId, String message) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/support/tickets/$ticketId/reply',
      body: {'message': message},
      parse: asMap,
    );
    return SupportReply.fromJson(res.data);
  }
}
