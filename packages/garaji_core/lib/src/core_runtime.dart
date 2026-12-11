import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api/api_client.dart';
import 'api/endpoints/auth_api.dart';
import 'api/endpoints/captain_api.dart';
import 'api/endpoints/config_api.dart';
import 'api/endpoints/content_api.dart';
import 'api/endpoints/geo_api.dart';
import 'api/endpoints/mail_api.dart';
import 'api/endpoints/notifications_api.dart';
import 'api/endpoints/pricing_api.dart';
import 'api/endpoints/rides_api.dart';
import 'api/endpoints/support_api.dart';
import 'api/endpoints/wallet_api.dart';
import 'api/mock/fixture_adapter.dart';
import 'auth/auth_controller.dart';
import 'auth/auth_events.dart';
import 'auth/auth_repository.dart';
import 'auth/device_id_service.dart';
import 'auth/guest_mode.dart';
import 'auth/token_storage.dart';
import 'bootstrap/bootstrap_controller.dart';
import 'config/app_environment.dart';
import 'config/config_repository.dart';
import 'location/location_service.dart';
import 'push/fcm_service.dart';
import 'push/push_bus.dart';
import 'utils/logger.dart';
import 'utils/server_clock.dart';

class GarajiCore {
  GarajiCore._({
    required this.environment,
    required this.prefs,
    required this.clock,
    required this.tokenStorage,
    required this.deviceIdService,
    required this.authEvents,
    required this.apiClient,
    required this.auth,
    required this.bootstrap,
    required this.configRepository,
    required this.pushBus,
    required this.fcm,
    required this.location,
  });

  static Future<GarajiCore> boot({AppEnvironment? environment}) async {
    final env = environment ?? AppEnvironment.fromDartDefine();
    Log.i('إقلاع الحزمة: $env');

    final prefs = await SharedPreferences.getInstance();
    final clock = ServerClock();
    final tokenStorage = TokenStorage();
    await tokenStorage.warmUp();
    final deviceIdService = DeviceIdService(tokenStorage);
    final authEvents = AuthEvents();

    HttpClientAdapter? adapter;
    if (env.useMock) {
      adapter = await FixtureAdapter.create(
        scenario: env.mockScenario,
        delay: Duration(milliseconds: env.mockDelayMs),
      );
    }

    final apiClient = ApiClient(
      environment: env,
      clock: clock,
      adapter: adapter,
      appVersion: () => _appVersionCache ?? '0.0.0',
      platform: () => deviceIdService.platform.value,
      deviceId: () => _deviceIdCache,
      readToken: () => tokenStorage.cachedToken,
      onSessionExpired: authEvents.sessionExpired,
    );

    _deviceIdCache = await deviceIdService.deviceId();
    _appVersionCache = await deviceIdService.appVersion();

    final authApi = AuthApi(apiClient);
    final configApi = ConfigApi(apiClient);

    final authRepository = AuthRepository(
      api: authApi,
      storage: tokenStorage,
      device: deviceIdService,
      events: authEvents,
    );
    final auth = AuthController(
      repository: authRepository,
      guest: GuestMode(prefs),
      events: authEvents,
    );
    final configRepository =
        ConfigRepository(api: configApi, prefs: prefs);

    final pushBus = PushBus();
    final fcm = FcmService(
      app: env.app,
      environment: env,
      bus: pushBus,
      device: deviceIdService,
      authApi: authApi,
      canRegister: () => auth.state.isAuthenticated,
    );
    final location = LocationService();

    auth.addListener(() {
      if (!auth.state.isAuthenticated) fcm.forgetRegistration();
    });

    final bootstrap = BootstrapController(
      configRepository: configRepository,
      configApi: configApi,
      auth: auth,
      environment: env,
      currentVersion: deviceIdService.appVersion,
      platform: () => deviceIdService.platform.value,
    );

    return GarajiCore._(
      environment: env,
      prefs: prefs,
      clock: clock,
      tokenStorage: tokenStorage,
      deviceIdService: deviceIdService,
      authEvents: authEvents,
      apiClient: apiClient,
      auth: auth,
      bootstrap: bootstrap,
      configRepository: configRepository,
      pushBus: pushBus,
      fcm: fcm,
      location: location,
    );
  }

  static String? _deviceIdCache;
  static String? _appVersionCache;

  final AppEnvironment environment;
  final SharedPreferences prefs;
  final ServerClock clock;
  final TokenStorage tokenStorage;
  final DeviceIdService deviceIdService;
  final AuthEvents authEvents;
  final ApiClient apiClient;
  final AuthController auth;
  final BootstrapController bootstrap;
  final ConfigRepository configRepository;

  final PushBus pushBus;

  final FcmService fcm;

  final LocationService location;

  late final AuthApi authApi = AuthApi(apiClient);
  late final ConfigApi configApi = ConfigApi(apiClient);
  late final GeoApi geoApi = GeoApi(apiClient);
  late final PricingApi pricingApi = PricingApi(apiClient);
  late final RidesApi ridesApi = RidesApi(apiClient);
  late final CaptainApi captainApi = CaptainApi(apiClient);
  late final WalletApi walletApi = WalletApi(apiClient);
  late final ContentApi contentApi = ContentApi(apiClient);
  late final SupportApi supportApi = SupportApi(apiClient);
  late final NotificationsApi notificationsApi = NotificationsApi(apiClient);
  late final MailApi mailApi = MailApi(apiClient);

  Future<void> dispose() async {
    auth.dispose();
    bootstrap.dispose();
    authEvents.dispose();
    clock.dispose();
  }
}
