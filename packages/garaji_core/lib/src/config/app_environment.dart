import 'package:flutter/foundation.dart';

enum Env { dev, staging, prod }

enum AppKind { rider, captain }

@immutable
class AppEnvironment {
  const AppEnvironment({
    required this.env,
    required this.app,
    required this.apiBaseUrl,
    required this.uploadsBaseUrl,
    required this.useMock,
    this.mockScenario = '',
    this.mockDelayMs = 0,
    this.mockPush = false,
  });

  factory AppEnvironment.fromDartDefine() {
    const rawEnv = String.fromEnvironment('GARAJI_ENV', defaultValue: 'prod');
    const rawApp = String.fromEnvironment('GARAJI_APP', defaultValue: 'captain');
    const overrideBase = String.fromEnvironment('GARAJI_API_BASE');
    const useMock = bool.fromEnvironment('GARAJI_USE_MOCK');
    const scenario = String.fromEnvironment('GARAJI_MOCK_SCENARIO');
    const delayMs = int.fromEnvironment('GARAJI_MOCK_DELAY_MS');
    const mockPush = bool.fromEnvironment('GARAJI_MOCK_PUSH');

    final env = switch (rawEnv) {
      'prod' || 'production' => Env.prod,
      'staging' => Env.staging,
      _ => Env.dev,
    };
    final app = rawApp == 'captain' ? AppKind.captain : AppKind.rider;

    return AppEnvironment(
      env: env,
      app: app,
      apiBaseUrl: overrideBase.isNotEmpty ? overrideBase : _baseUrlFor(env),
      uploadsBaseUrl: _uploadsBaseUrl,
      useMock: useMock || (env == Env.dev && overrideBase.isEmpty),
      mockScenario: scenario,
      mockDelayMs: delayMs,
      mockPush: mockPush,
    );
  }

  static const String _prodBase = 'https://dh.garaji.taxi/api/v2';
  static const String _stagingBase = 'https://dh.garaji.taxi/api/v2-staging';
  static const String _uploadsBaseUrl = 'https://dh.garaji.taxi/';

  static String _baseUrlFor(Env env) => switch (env) {
        Env.prod => _prodBase,
        Env.staging => _stagingBase,
        Env.dev => _stagingBase,
      };

  final Env env;
  final AppKind app;
  final String apiBaseUrl;
  final String uploadsBaseUrl;
  final bool useMock;
  final String mockScenario;
  final int mockDelayMs;
  final bool mockPush;

  bool get isProd => env == Env.prod;
  bool get isStaging => env == Env.staging;

  String get appHeader => app == AppKind.captain ? 'captain' : 'rider';

  String get versionApp => appHeader;

  @override
  String toString() =>
      'AppEnvironment(env: ${env.name}, app: ${app.name}, base: $apiBaseUrl, '
      'mock: $useMock${mockScenario.isEmpty ? '' : '/$mockScenario'})';
}
