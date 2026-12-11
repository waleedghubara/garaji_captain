import '../../models/notifications/notification_item.dart';
import '../api_client.dart';
import '../api_envelope.dart';
import '_parsers.dart';

class NotificationsApi {
  const NotificationsApi(this._client);

  final ApiClient _client;

  Future<Paginated<NotificationItem>> list({int page = 1}) async {
    final res = await _client.get<List<NotificationItem>>(
      '/notifications',
      query: {'page': page},
      parse: (data) => asList(data, NotificationItem.fromJson),
    );
    return Paginated(
      items: res.data,
      page: res.meta.pagination ??
          PageInfo(page: page, perPage: 25, total: res.data.length,
              hasMore: false,),
    );
  }

  Future<void> markRead(int id) =>
      _client.post<void>('/notifications/$id/read', parse: asVoid);

  Future<void> markAllRead() =>
      _client.post<void>('/notifications/read-all', parse: asVoid);
}
