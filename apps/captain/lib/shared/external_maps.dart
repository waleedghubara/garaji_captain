import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:garaji_core/garaji_core.dart' show haversineMeters;
import 'package:url_launcher/url_launcher.dart';

class ExternalMaps {
  const ExternalMaps._();

  static const MethodChannel channel = MethodChannel('garaji/navigation');

  static const double roadSnapMeters = 50;

  static ({double lat, double lng}) wazePoint({
    required double lat,
    required double lng,
    ({double lat, double lng})? road,
  }) {
    if (road == null) return (lat: lat, lng: lng);
    final gap = haversineMeters(lat, lng, road.lat, road.lng);
    return gap > roadSnapMeters ? road : (lat: lat, lng: lng);
  }

  static List<Uri> candidates({
    required double lat,
    required double lng,
    required TargetPlatform platform,
  }) {
    final point = '${_coord(lat)},${_coord(lng)}';

    final web = Uri.parse(
      'https://www.google.com/maps/dir/?api=1'
      '&destination=$point&travelmode=driving',
    );

    return switch (platform) {
      TargetPlatform.android => [
          Uri.parse('google.navigation:q=$point'),
          web,
        ],
      TargetPlatform.iOS => [
          Uri.parse('comgooglemaps://?daddr=$point&directionsmode=driving'),
          Uri.parse('maps://?daddr=$point&dirflg=d'),
          web,
        ],
      _ => [web],
    };
  }

  static Future<bool> open({
    required double lat,
    required double lng,
    ({double lat, double lng})? road,
    TargetPlatform? platform,
  }) async {
    final target = platform ?? _current();

    if (target == TargetPlatform.android) {
      final waze = wazePoint(lat: lat, lng: lng, road: road);
      try {
        final opened = await channel.invokeMethod<bool>('navigate', {
          'lat': lat,
          'lng': lng,
          if (waze.lat != lat || waze.lng != lng) ...{'wazeLat': waze.lat, 'wazeLng': waze.lng},
        });
        if (opened ?? false) return true;
      } on PlatformException {
        // Fall through to launch an external map URL.
      } on MissingPluginException {
        // Fall through to launch an external map URL.
      }
    }

    for (final uri in candidates(lat: lat, lng: lng, platform: target)) {
      try {
        if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          return true;
        }
      } catch (_) {
      }
    }

    return false;
  }

  static String _coord(double value) => value.toStringAsFixed(6);

  static TargetPlatform _current() {
    if (kIsWeb) return TargetPlatform.android;
    if (Platform.isIOS) return TargetPlatform.iOS;
    if (Platform.isAndroid) return TargetPlatform.android;
    return TargetPlatform.linux;
  }
}
