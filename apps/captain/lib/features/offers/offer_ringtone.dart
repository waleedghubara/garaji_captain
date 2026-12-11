import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../notifications/notification_settings_provider.dart';
import '../mail/mail_offer_inbox.dart';
import 'offer_inbox_provider.dart';

abstract class RingtonePlayer {
  const RingtonePlayer();

  Future<void> loop();

  Future<void> stop();
}

class AudioRingtonePlayer extends RingtonePlayer {
  AudioRingtonePlayer({AudioPlayer? player}) : _player = player ?? AudioPlayer() {
    _player.positionUpdater = null;
  }

  final AudioPlayer _player;

  @override
  Future<void> loop() async {
    try {
      await _player.setReleaseMode(ReleaseMode.loop);
      await _player.play(AssetSource('sounds/ride_offer.wav'));
    } catch (_) {
    }
  }

  @override
  Future<void> stop() async {
    try {
      await _player.stop();
    } catch (_) {
    }
  }
}

final ringtonePlayerProvider = Provider<RingtonePlayer>((ref) => AudioRingtonePlayer());

class OfferRingtoneController extends ConsumerStatefulWidget {
  const OfferRingtoneController({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<OfferRingtoneController> createState() => _OfferRingtoneControllerState();
}

class _OfferRingtoneControllerState extends ConsumerState<OfferRingtoneController>
    with WidgetsBindingObserver {
  bool _playing = false;
  bool _foreground = true;

  late final RingtonePlayer _player = ref.read(ringtonePlayerProvider);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (_playing) unawaited(_player.stop());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    _sync();
  }

  void _sync() {
    final signedIn = ref.read(authStateProvider).isAuthenticated;
    final hasOffer = signedIn &&
        (ref.read(offerInboxProvider).current != null ||
            ref.read(mailOfferProvider).current != null);
    final repeat = ref.read(notificationSettingsProvider).value?.repeatOfferRingtone ?? true;
    final shouldPlay = hasOffer && repeat && _foreground;
    if (shouldPlay == _playing) return;
    _playing = shouldPlay;
    unawaited(shouldPlay ? _player.loop() : _player.stop());
  }

  @override
  Widget build(BuildContext context) {
    final signedIn = ref.watch(authStateProvider).isAuthenticated;
    if (signedIn) {
      ref.listen(offerInboxProvider.select((s) => s.current), (_, _) => _sync());
      ref.listen(mailOfferProvider.select((s) => s.current), (_, _) => _sync());
      ref.listen(notificationSettingsProvider, (_, _) => _sync());
    } else if (_playing) {
      _sync();
    }
    return widget.child;
  }
}
