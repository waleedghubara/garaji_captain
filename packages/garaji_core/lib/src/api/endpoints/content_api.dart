import '../../models/content/content.dart';
import '../api_client.dart';
import '_parsers.dart';

class ContentApi {
  const ContentApi(this._client);

  final ApiClient _client;

  Future<List<Banner>> banners({required String audience}) async {
    final res = await _client.get<List<Banner>>(
      '/content/banners',
      query: {'audience': audience},
      parse: (data) => asList(data, Banner.fromJson),
    );
    return res.data;
  }

  Future<ContentPage> page(String slug) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/content/pages/$slug',
      parse: asMap,
    );
    return ContentPage.fromJson(res.data);
  }

  Future<List<CancellationReason>> cancellationReasons(String audience) async {
    final res = await _client.get<List<CancellationReason>>(
      '/content/cancellation-reasons',
      query: {'for': audience},
      parse: (data) => asList(data, CancellationReason.fromJson),
    );
    return res.data;
  }

  Future<SupportSettings> supportSettings() async {
    final res = await _client.get<Map<String, dynamic>>(
      '/support/settings',
      parse: asMap,
    );
    return SupportSettings.fromJson(res.data);
  }
}
