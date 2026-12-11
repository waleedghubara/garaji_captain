import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../app/messenger_provider.dart';
import '../app/router.dart';
import '../features/account/captain_profile_provider.dart';
import '../features/notifications/notification_settings_provider.dart';
import '../features/trip/trip_session_provider.dart';
import '../features/wallet/wallet_provider.dart';
import '../firebase_options.dart';
import 'deep_link_mapper.dart';
import 'foreground_notice.dart';

class DeepLinkExecutor {
  const DeepLinkExecutor({
    required this.router,
    required this.isActiveTrip,
    required this.refreshWallet,
    required this.refreshProfile,
  });

  DeepLinkExecutor.ofRef(Ref ref, this.router)
      : isActiveTrip = ((tripId) =>
            ref.exists(tripSessionProvider(tripId)) &&
            (ref.read(tripSessionProvider(tripId)).value?.trip.status.isActive ?? false)),
        refreshWallet = (() {
          if (ref.exists(walletProvider)) ref.invalidate(walletProvider);
        }),
        refreshProfile =
            (() => unawaited(refreshCaptainProfile(ref.read(authControllerProvider))));

  DeepLinkExecutor.ofWidgetRef(WidgetRef ref, this.router)
      : isActiveTrip = ((tripId) =>
            ref.exists(tripSessionProvider(tripId)) &&
            (ref.read(tripSessionProvider(tripId)).value?.trip.status.isActive ?? false)),
        refreshWallet = (() {
          if (ref.exists(walletProvider)) ref.invalidate(walletProvider);
        }),
        refreshProfile =
            (() => unawaited(refreshCaptainProfile(ref.read(authControllerProvider))));

  final GoRouter router;

  final bool Function(int tripId) isActiveTrip;
  final void Function() refreshWallet;
  final void Function() refreshProfile;

  static const Set<String> _tabs = {Routes.home, Routes.schedule, Routes.wallet, Routes.more};

  void execute(DeepLinkAction action) {
    switch (action) {
      case Navigate(:final path, :final refresh):
        _refresh(refresh);
        final current = router.state.uri.path;
        if (current == path) return;
        if (_tabs.contains(path)) {
          router.go(path);
        } else {
          unawaited(router.push(path));
        }
      case RefreshOnly(:final targets):
        _refresh(targets);
      case NoAction():
        break;
    }
  }

  void follow(Map<String, dynamic> data) =>
      execute(DeepLinkMapper.route(data, isActiveTrip: isActiveTrip));

  void _refresh(Set<DeepLinkRefresh> targets) {
    for (final target in targets) {
      switch (target) {
        case DeepLinkRefresh.wallet:
          refreshWallet();
        case DeepLinkRefresh.profile:
          refreshProfile();
      }
    }
  }
}

class PushBootstrap extends ConsumerStatefulWidget {
  const PushBootstrap({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<PushBootstrap> createState() => _PushBootstrapState();
}

class _PushBootstrapState extends ConsumerState<PushBootstrap> {
  StreamSubscription<PushEvent>? _opened;
  StreamSubscription<PushEvent>? _foreground;
  final _banner = ForegroundBanner();
  bool _registered = false;

  PushEvent? _lastForeground;
  PushEvent? _lastOpened;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_start()));
  }

  Future<void> _start() async {
    if (!mounted) return;
    final fcm = ref.read(fcmServiceProvider);
    fcm.firebaseOptions = () => DefaultFirebaseOptions.currentPlatform;
    try {
      await fcm.init();
    } catch (error) {
      Log.w('تعذّرت تهيئة الدفع: $error');
    }
    if (!mounted) return;
    _opened = fcm.onOpened.listen(_onOpened);
    _foreground = ref.read(pushBusProvider).stream.listen(_onForeground);
    if (ref.read(authStateProvider).isAuthenticated) await _onSignedIn();
  }

  Future<void> _onSignedIn() async {
    if (_registered || !mounted) return;
    _registered = true;
    final fcm = ref.read(fcmServiceProvider);
    try {
      await fcm.requestPermission();
      await fcm.registerIfAuthenticated();
    } catch (error) {
      Log.w('تعذّر تسجيل الدفع: $error');
    }
    if (!mounted) return;
    final initial = fcm.initialEvent;
    if (initial != null) {
      fcm.initialEvent = null;
      _onOpened(initial);
    }
  }

  void _onOpened(PushEvent event) {
    if (!mounted) return;
    _lastOpened = event;
    if (identical(event, _lastForeground)) _banner.hide();
    if (!ref.read(authStateProvider).isAuthenticated) return;
    DeepLinkExecutor.ofWidgetRef(ref, ref.read(appRouterProvider)).follow(event.raw);
  }

  void _onForeground(PushEvent event) {
    if (!mounted) return;
    if (identical(event, _lastOpened)) return;
    _lastForeground = event;
    if (!ref.read(authStateProvider).isAuthenticated) return;

    final router = ref.read(appRouterProvider);
    final executor = DeepLinkExecutor.ofWidgetRef(ref, router);
    final notice = CaptainForegroundNotices.notice(
      event,
      currentPath: router.state.uri.path,
      isActiveTrip: executor.isActiveTrip,
    );
    if (notice == null) return;
    final messenger = ref.read(rootMessengerKeyProvider).currentState;
    if (messenger == null) return;
    _banner.show(messenger, notice, onOpen: (path) => executor.execute(Navigate(path)));
  }

  @override
  void dispose() {
    _opened?.cancel();
    _foreground?.cancel();
    _banner.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authStateProvider, (previous, next) {
      if (next.isAuthenticated && !(previous?.isAuthenticated ?? false)) {
        unawaited(_onSignedIn());
      }
    });
    ref.listen(notificationSettingsProvider, (_, next) {
      final settings = next.value;
      if (settings != null) {
        ref.read(fcmServiceProvider).iosSoundResolver = settings.iosSoundFor;
      }
    });
    return widget.child;
  }
}
