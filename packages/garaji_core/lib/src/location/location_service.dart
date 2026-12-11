import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:geolocator/geolocator.dart';

import '../auth/auth_state.dart';
import '../utils/logger.dart';

enum LocationPermissionState {
  granted,

  grantedWhileInUse,

  denied,

  deniedForever,

  serviceDisabled,

  blockedGuest,
}

extension LocationPermissionStateX on LocationPermissionState {
  bool get isUsable =>
      this == LocationPermissionState.granted ||
      this == LocationPermissionState.grantedWhileInUse;
}

class LocationService {
  LocationService({GeolocatorPlatformFacade? platform})
      : _platform = platform ?? const GeolocatorPlatformFacade();

  final GeolocatorPlatformFacade _platform;

  Future<LocationPermissionState> requestWhenInUse(AuthState auth) async {
    if (!auth.isAuthenticated) {
      Log.i('طلب موقع من ضيف — مرفوض بلا نافذة');
      return LocationPermissionState.blockedGuest;
    }

    if (!await _platform.isLocationServiceEnabled()) {
      return LocationPermissionState.serviceDisabled;
    }

    var permission = await _platform.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await _platform.requestPermission();
    }

    return _map(permission);
  }

  Future<LocationPermissionState> requestAlways(AuthState auth) async {
    final first = await requestWhenInUse(auth);
    if (!first.isUsable) {
      return first;
    }
    if (first == LocationPermissionState.granted) {
      return first;
    }

    return _map(await _platform.requestPermission());
  }

  Future<LocationPermissionState> current(AuthState auth) async {
    if (!auth.isAuthenticated) return LocationPermissionState.blockedGuest;
    if (!await _platform.isLocationServiceEnabled()) {
      return LocationPermissionState.serviceDisabled;
    }

    return _map(await _platform.checkPermission());
  }

  Future<Position?> currentPosition({
    LocationAccuracy accuracy = LocationAccuracy.high,
    Duration timeout = const Duration(seconds: 12),
  }) async {
    try {
      return await _platform.getCurrentPosition(accuracy, timeout);
    } catch (error) {
      Log.w('تعذّر تحديد الموقع: $error');
      return null;
    }
  }

  Future<Position?> lastKnownPosition() async {
    try {
      return await _platform.getLastKnownPosition();
    } catch (error) {
      Log.w('تعذّر قراءة آخر موقع معروف: $error');
      return null;
    }
  }

  Stream<Position> stream({
    int distanceFilterMeters = 10,
    bool background = false,
  }) =>
      _platform.positionStream(distanceFilterMeters, background: background);

  Future<bool> openSettings() => _platform.openAppSettings();

  Future<bool> openLocationSettings() => _platform.openLocationSettings();

  static LocationPermissionState _map(LocationPermission permission) =>
      switch (permission) {
        LocationPermission.always => LocationPermissionState.granted,
        LocationPermission.whileInUse =>
          LocationPermissionState.grantedWhileInUse,
        LocationPermission.deniedForever =>
          LocationPermissionState.deniedForever,
        LocationPermission.denied ||
        LocationPermission.unableToDetermine =>
          LocationPermissionState.denied,
      };
}

class GeolocatorPlatformFacade {
  const GeolocatorPlatformFacade();

  Future<bool> isLocationServiceEnabled() =>
      Geolocator.isLocationServiceEnabled();

  Future<LocationPermission> checkPermission() => Geolocator.checkPermission();

  Future<LocationPermission> requestPermission() =>
      Geolocator.requestPermission();

  Future<Position> getCurrentPosition(
    LocationAccuracy accuracy,
    Duration timeout,
  ) =>
      Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: accuracy,
          timeLimit: timeout,
        ),
      );

  Future<Position?> getLastKnownPosition() => Geolocator.getLastKnownPosition();

  Future<bool> openLocationSettings() => Geolocator.openLocationSettings();

  Stream<Position> positionStream(
    int distanceFilterMeters, {
    bool background = false,
  }) {
    if (background && !kIsWeb && Platform.isIOS) {
      return Geolocator.getPositionStream(
        locationSettings: AppleSettings(
          accuracy: LocationAccuracy.best,
          distanceFilter: 0,
          allowBackgroundLocationUpdates: true,
          pauseLocationUpdatesAutomatically: false,
          showBackgroundLocationIndicator: true,
          activityType: ActivityType.automotiveNavigation,
        ),
      );
    }

    return Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: distanceFilterMeters,
      ),
    );
  }

  Future<bool> openAppSettings() => Geolocator.openAppSettings();
}
