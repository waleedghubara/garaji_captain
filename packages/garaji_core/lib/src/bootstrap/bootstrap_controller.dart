import 'dart:async';

import 'package:flutter/foundation.dart';

import '../api/endpoints/config_api.dart';
import '../auth/auth_controller.dart';
import '../config/app_environment.dart';
import '../config/config_repository.dart';
import '../models/config/config.dart';
import '../utils/logger.dart';
import 'bootstrap_state.dart';

class BootstrapController extends ChangeNotifier {
  BootstrapController({
    required this._configRepository,
    required this._configApi,
    required this._auth,
    required this._environment,
    required this._currentVersion,
    required this._platform,
  });

  final ConfigRepository _configRepository;
  final ConfigApi _configApi;
  final AuthController _auth;
  final AppEnvironment _environment;
  final Future<String> Function() _currentVersion;
  final String Function() _platform;

  BootstrapState _state = const BootstrapState.loading();
  BootstrapState get state => _state;

  bool _versionChecked = false;

  AppVersionInfo? _forced;

  AppConfig? get config =>
      _state is BootstrapReady ? (_state as BootstrapReady).config : null;

  void reset() => _set(const BootstrapState.loading());

  Future<void> run({bool warm = false}) async {
    _set(const BootstrapState.loading());
    try {
      final AppConfig config;
      final cached = _configRepository.cached;
      if (warm && cached != null && _configRepository.isFresh) {
        config = cached;
        unawaited(_configRepository.refreshInBackground());
      } else {
        config = await _configRepository.load();
      }

      AppVersionInfo? version;
      if (!(warm && _versionChecked)) {
        version = await _checkVersion();
        _versionChecked = true;
      }
      if (version != null && version.isForceUpdate) {
        _forced = version;
        _set(BootstrapState.forceUpdate(version));
        return;
      }

      await _auth.restore();

      final forced = _forced;
      if (forced != null) {
        _set(BootstrapState.forceUpdate(forced));
        return;
      }

      _set(BootstrapState.ready(
        config: config,
        softUpdate: (version?.needsUpdate ?? false) ? version : null,
      ));
    } catch (error, stack) {
      Log.e('فشل الإقلاع', error: error, stackTrace: stack);
      _set(BootstrapState.failed(error));
    }
  }

  Future<void> retry() => run();

  Future<void> recheckVersion() async {
    final version = await _checkVersion();
    _versionChecked = true;
    if (version == null) return;
    if (version.isForceUpdate) {
      _forced = version;
      _set(BootstrapState.forceUpdate(version));
      return;
    }
    final current = _state;
    if (current is! BootstrapReady) return;
    final soft = version.needsUpdate ? version : null;
    if (soft == current.softUpdate) return;
    _set(BootstrapState.ready(config: current.config, softUpdate: soft));
  }

  Future<AppVersionInfo?> _checkVersion() async {
    try {
      return await _configApi
          .appVersion(
            app: _environment.app,
            platform: _platform(),
            current: await _currentVersion(),
          )
          .timeout(const Duration(seconds: 5));
    } catch (error) {
      Log.w('تعذّر فحص الإصدار: $error');
      return null;
    }
  }

  void _set(BootstrapState next) {
    _state = next;
    notifyListeners();
  }
}
