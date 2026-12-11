import 'package:flutter_riverpod/flutter_riverpod.dart';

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
import 'auth/auth_controller.dart';
import 'auth/auth_events.dart';
import 'auth/auth_state.dart';
import 'bootstrap/bootstrap_controller.dart';
import 'bootstrap/bootstrap_state.dart';
import 'config/app_environment.dart';
import 'core_runtime.dart';
import 'models/config/config.dart';
import 'push/fcm_service.dart';
import 'push/push_bus.dart';
import 'utils/connectivity.dart';
import 'utils/server_clock.dart';

final garajiCoreProvider = Provider<GarajiCore>(
  (ref) => throw UnimplementedError(
    'garajiCoreProvider يجب تجاوزه بنتيجة GarajiCore.boot()',
  ),
);

final appEnvironmentProvider = Provider<AppEnvironment>(
  (ref) => ref.watch(garajiCoreProvider).environment,
);

final apiClientProvider = Provider<ApiClient>(
  (ref) => ref.watch(garajiCoreProvider).apiClient,
);

final pushBusProvider = Provider<PushBus>(
  (ref) => ref.watch(garajiCoreProvider).pushBus,
);

final fcmServiceProvider = Provider<FcmService>(
  (ref) => ref.watch(garajiCoreProvider).fcm,
);

final serverClockProvider = Provider<ServerClock>(
  (ref) => ref.watch(garajiCoreProvider).clock,
);

final authControllerProvider = Provider<AuthController>(
  (ref) => ref.watch(garajiCoreProvider).auth,
);

final authEventsProvider = Provider<AuthEvents>(
  (ref) => ref.watch(garajiCoreProvider).authEvents,
);

final authStateProvider =
    NotifierProvider<AuthStateNotifier, AuthState>(AuthStateNotifier.new);

class AuthStateNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    final controller = ref.watch(authControllerProvider);
    void listener() => state = controller.state;
    controller.addListener(listener);
    ref.onDispose(() => controller.removeListener(listener));
    return controller.state;
  }
}

final bootstrapControllerProvider = Provider<BootstrapController>(
  (ref) => ref.watch(garajiCoreProvider).bootstrap,
);

final bootstrapStateProvider =
    NotifierProvider<BootstrapStateNotifier, BootstrapState>(
  BootstrapStateNotifier.new,
);

class BootstrapStateNotifier extends Notifier<BootstrapState> {
  @override
  BootstrapState build() {
    final controller = ref.watch(bootstrapControllerProvider);
    void listener() => state = controller.state;
    controller.addListener(listener);
    ref.onDispose(() => controller.removeListener(listener));
    return controller.state;
  }
}

final appConfigProvider = Provider<AppConfig>((ref) {
  final state = ref.watch(bootstrapStateProvider);
  if (state is! BootstrapReady) {
    throw StateError('appConfigProvider قُرئ قبل اكتمال الإقلاع');
  }
  return state.config;
});

final softUpdateProvider = Provider<AppVersionInfo?>((ref) {
  final state = ref.watch(bootstrapStateProvider);
  return state is BootstrapReady ? state.softUpdate : null;
});

final connectivityWatcherProvider =
    Provider<ConnectivityWatcher>((ref) => PlusConnectivityWatcher());

final isOnlineProvider = StreamProvider<bool>(
  (ref) => ref.watch(connectivityWatcherProvider).online,
);

final authApiProvider =
    Provider<AuthApi>((ref) => ref.watch(garajiCoreProvider).authApi);
final configApiProvider =
    Provider<ConfigApi>((ref) => ref.watch(garajiCoreProvider).configApi);
final geoApiProvider =
    Provider<GeoApi>((ref) => ref.watch(garajiCoreProvider).geoApi);
final pricingApiProvider =
    Provider<PricingApi>((ref) => ref.watch(garajiCoreProvider).pricingApi);
final ridesApiProvider =
    Provider<RidesApi>((ref) => ref.watch(garajiCoreProvider).ridesApi);
final captainApiProvider =
    Provider<CaptainApi>((ref) => ref.watch(garajiCoreProvider).captainApi);
final walletApiProvider =
    Provider<WalletApi>((ref) => ref.watch(garajiCoreProvider).walletApi);
final contentApiProvider =
    Provider<ContentApi>((ref) => ref.watch(garajiCoreProvider).contentApi);
final supportApiProvider =
    Provider<SupportApi>((ref) => ref.watch(garajiCoreProvider).supportApi);
final notificationsApiProvider = Provider<NotificationsApi>(
  (ref) => ref.watch(garajiCoreProvider).notificationsApi,
);
final mailApiProvider =
    Provider<MailApi>((ref) => ref.watch(garajiCoreProvider).mailApi);
