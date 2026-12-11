import 'dart:async';
import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../api/endpoints/auth_api.dart';
import '../auth/device_id_service.dart';
import '../config/app_environment.dart';
import '../models/auth/user.dart';
import '../utils/logger.dart';
import 'notification_channels.dart';
import 'push_bus.dart';
import 'push_event.dart';
import 'push_routes.dart';

@pragma('vm:entry-point')
Future<void> garajiFcmBackgroundHandler(RemoteMessage message) async {
}

class FcmService {
  FcmService({
    required this.app,
    required this.environment,
    required PushBus bus,
    DeviceIdService? device,
    AuthApi? authApi,
    FirebaseMessaging? messaging,
    FlutterLocalNotificationsPlugin? local,
    bool Function()? canRegister,
  })  : _local = local ?? FlutterLocalNotificationsPlugin(),
        _canRegister = canRegister ?? _always,
        routes = PushRoutes.forApp(app) {
    _bus = bus;
    _device = device;
    _authApi = authApi;
    _messaging = messaging;
  }

  final AppKind app;
  final AppEnvironment environment;
  final FlutterLocalNotificationsPlugin _local;

  final bool Function() _canRegister;
  static bool _always() => true;

  late final PushBus _bus;
  late final DeviceIdService? _device;
  late final AuthApi? _authApi;
  late final FirebaseMessaging? _messaging;

  final PushRoutes routes;

  PushEvent? initialEvent;

  DateTime? initialEventAt;
  static const Duration initialEventMaxAge = Duration(minutes: 2);

  PushEvent? takeInitialEvent({DateTime? now}) {
    final event = initialEvent;
    final at = initialEventAt;
    initialEvent = null;
    initialEventAt = null;
    if (event == null) return null;
    if (at != null && (now ?? DateTime.now()).difference(at) > initialEventMaxAge) {
      Log.i('إشعارُ الإقلاع قديمٌ — أُهمل');
      return null;
    }
    return event;
  }

  FirebaseOptions Function()? firebaseOptions;

  final StreamController<PushEvent> _opened =
      StreamController<PushEvent>.broadcast();

  Stream<PushEvent> get onOpened => _opened.stream;

  String? Function(String channelId) iosSoundResolver = iosSoundForChannel;

  String? _lastRegisteredToken;
  bool _started = false;
  Future<void>? _starting;

  int _registrationEpoch = 0;

  Future<void> init() {
    if (environment.useMock) {
      Log.i('وضع المحاكاة — تُتخطّى تهيئة الدفع');
      return Future<void>.value();
    }
    if (_started) return Future<void>.value();
    return _starting ??= _init().then((_) {
      _started = true;
    }).whenComplete(() => _starting = null);
  }

  Future<void> _init() async {
    await _createChannels();

    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: firebaseOptions?.call());
    }

    final messaging = _messaging ?? FirebaseMessaging.instance;

    final initial = await messaging.getInitialMessage();
    if (initial != null) {
      initialEvent = PushEvent.fromData(initial.data);
      initialEventAt = DateTime.now();
    } else {
      try {
        final launch = await _local.getNotificationAppLaunchDetails();
        final payload = launch?.notificationResponse?.payload;
        if ((launch?.didNotificationLaunchApp ?? false) && payload != null && payload.isNotEmpty) {
          initialEvent = PushEvent.fromData(decodePayload(payload));
          initialEventAt = DateTime.now();
        }
      } catch (error) {
        Log.w('تعذّرت قراءة إشعار الإقلاع: $error');
      }
    }

    FirebaseMessaging.onMessage.listen(_onForeground);
    FirebaseMessaging.onMessageOpenedApp.listen(_onOpened);

    messaging.onTokenRefresh.listen((token) {
      unawaited(_registerToken(token));
    });
  }

  static void registerBackgroundHandler(AppEnvironment environment) {
    if (environment.useMock) return;
    FirebaseMessaging.onBackgroundMessage(garajiFcmBackgroundHandler);
  }

  @visibleForTesting
  void emitOpened(PushEvent event) {
    _bus.emit(event);
    _opened.add(event);
  }

  Future<bool> requestPermission() async {
    if (environment.useMock) return true;

    final messaging = _messaging ?? FirebaseMessaging.instance;
    final settings = await messaging.requestPermission();
    final granted =
        settings.authorizationStatus == AuthorizationStatus.authorized ||
            settings.authorizationStatus == AuthorizationStatus.provisional;

    Log.i('إذن الإشعارات: ${settings.authorizationStatus.name}');
    return granted;
  }

  Future<void> registerIfAuthenticated() async {
    if (environment.useMock) return;

    final messaging = _messaging ?? FirebaseMessaging.instance;
    final token = await messaging.getToken();
    if (token == null || token.isEmpty) return;

    await _registerToken(token);
  }

  void forgetRegistration() {
    _lastRegisteredToken = null;
    _registrationEpoch++;
  }

  Future<void> _registerToken(String token) async {
    if (!_canRegister()) return;
    if (token == _lastRegisteredToken) return;

    final api = _authApi;
    final device = _device;
    if (api == null || device == null) return;

    final epoch = _registrationEpoch;
    try {
      await api.registerDevice(
        DeviceInfo(
          deviceId: await device.deviceId(),
          platform: device.platform,
          fcmToken: token,
          appVersion: await device.appVersion(),
        ),
      );
      if (epoch == _registrationEpoch) _lastRegisteredToken = token;
    } catch (error) {
      Log.w('تعذّر تسجيل توكن الجهاز: $error');
    }
  }

  Future<void> _createChannels() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwin = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    await _local.initialize(
      settings: const InitializationSettings(android: android, iOS: darwin),
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload == null || payload.isEmpty) return;
        _opened.add(PushEvent.fromData(decodePayload(payload)));
      },
    );

    final plugin = _local.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (plugin == null) return;

    for (final channel in NotificationChannels.forApp(app)) {
      await plugin.createNotificationChannel(channel);
    }
  }

  void _onForeground(RemoteMessage message) {
    final event = PushEvent.fromData(message.data);
    _bus.emit(event);

    if (silentPushTypes.contains(event.type)) {
      return;
    }
    if (message.notification != null) return;

    unawaited(_showLocal(event));
  }

  Future<void> _showLocal(PushEvent event) async {
    final title = event.title;
    final body = event.body;
    if (title == null && body == null) return;

    final channelId = NotificationChannels.channelForType(event.type, app);
    final channel = NotificationChannels.forApp(app)
        .where((c) => c.id == channelId)
        .firstOrNull;
    if (channel == null) return;

    final iosSound = iosSoundResolver(channel.id);
    await _local.show(
      id: event.type.hashCode,
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          channelDescription: channel.description,
          importance: channel.importance,
          priority: Priority.high,
          sound: channel.sound,
          ongoing: event is RideOfferEvent,
        ),
        iOS: DarwinNotificationDetails(
          presentSound: true,
          sound: iosSound,
        ),
      ),
      payload: encodePayload(event.raw),
    );
  }

  static String encodePayload(Map<String, String> data) => jsonEncode(data);

  static Map<String, dynamic> decodePayload(String payload) {
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {
    }
    return {'type': payload};
  }

  void _onOpened(RemoteMessage message) {
    final event = PushEvent.fromData(message.data);
    _bus.emit(event);
    _opened.add(event);
  }

  Future<void> dispose() => _opened.close();
}
