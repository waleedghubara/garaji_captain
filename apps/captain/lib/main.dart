import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import 'app/app.dart';
import 'app/session_teardown.dart';
import 'push/captain_background_handler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final environment = AppEnvironment.fromDartDefine();
  if (!environment.useMock) {
    FirebaseMessaging.onBackgroundMessage(captainBackgroundHandler);
  }

  final core = await GarajiCore.boot();

  runApp(
    SessionScope(
      overrides: [garajiCoreProvider.overrideWithValue(core)],
      child: const CaptainApp(),
    ),
  );
}
