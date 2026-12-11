import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

import 'notification_settings_store.dart';

abstract class NotificationPlatform {
  const NotificationPlatform();

  Future<bool> areNotificationsEnabled();

  Future<bool> isChannelEnabled(String channelId);

  Future<bool> openChannelSettings(String channelId);

  Future<bool> openAppNotificationSettings();

  Future<void> preview(String fileOrChannel);
}

class RealNotificationPlatform extends NotificationPlatform {
  RealNotificationPlatform({AudioPlayer? player}) : _player = player ?? AudioPlayer() {
    _player.positionUpdater = null;
  }

  static const MethodChannel _channel = MethodChannel('garaji/notifications');
  final AudioPlayer _player;

  bool get _android => defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<bool> areNotificationsEnabled() async {
    if (_android) {
      try {
        return await _channel.invokeMethod<bool>('areNotificationsEnabled') ?? true;
      } catch (_) {
        return true;
      }
    }
    return ph.Permission.notification.isGranted;
  }

  @override
  Future<bool> isChannelEnabled(String channelId) async {
    if (!_android) return true;
    try {
      return await _channel.invokeMethod<bool>('isChannelEnabled', {'channelId': channelId}) ?? true;
    } catch (_) {
      return true;
    }
  }

  @override
  Future<bool> openChannelSettings(String channelId) async {
    if (!_android) return ph.openAppSettings();
    try {
      return await _channel.invokeMethod<bool>('openChannelSettings', {'channelId': channelId}) ?? false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> openAppNotificationSettings() async {
    if (!_android) return ph.openAppSettings();
    try {
      return await _channel.invokeMethod<bool>('openAppNotificationSettings') ?? false;
    } catch (_) {
      return ph.openAppSettings();
    }
  }

  @override
  Future<void> preview(String fileOrChannel) async {
    final asset = NotificationSounds.assetFor(fileOrChannel);
    if (asset == null) return;
    try {
      await _player.stop();
      await _player.setReleaseMode(ReleaseMode.release);
      await _player.play(AssetSource(asset.replaceFirst('assets/', '')));
    } catch (_) {
    }
  }
}

final notificationPlatformProvider =
    Provider<NotificationPlatform>((ref) => RealNotificationPlatform());
