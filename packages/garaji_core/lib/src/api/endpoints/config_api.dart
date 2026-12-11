import '../../config/app_environment.dart';
import '../../models/config/config.dart';
import '../api_client.dart';
import '_parsers.dart';

class ConfigApi {
  const ConfigApi(this._client);

  final ApiClient _client;

  Future<AppConfig> config() async {
    final res =
        await _client.get<Map<String, dynamic>>('/config', parse: asMap);
    return AppConfig.fromJson(res.data);
  }

  Future<AppVersionInfo> appVersion({
    required AppKind app,
    required String platform,
    required String current,
  }) async {
    final res = await _client.get<Map<String, dynamic>>(
      '/app/version',
      query: {
        'app': app == AppKind.captain ? 'captain' : 'rider',
        'platform': platform,
        'current': current,
      },
      parse: asMap,
    );
    return AppVersionInfo.fromJson(res.data);
  }

  Future<HealthStatus> health() async {
    final res =
        await _client.get<Map<String, dynamic>>('/health', parse: asMap);
    return HealthStatus.fromJson(res.data);
  }
}
