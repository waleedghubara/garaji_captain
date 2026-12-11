import 'dart:async';

import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import 'deep_link_mapper.dart';

final class ForegroundNotice {
  const ForegroundNotice({required this.title, this.body, this.destination});

  final String title;
  final String? body;
  final String? destination;
}

class CaptainForegroundNotices {
  const CaptainForegroundNotices._();

  static ForegroundNotice? notice(
    PushEvent event, {
    required String currentPath,
    bool Function(int tripId)? isActiveTrip,
  }) {
    if (silentPushTypes.contains(event.type)) return null;
    if (event is RideOfferEvent || event is OfferClosedEvent || event is AppUpdateEvent) return null;
    if (event.type == 'mail_request_new') return null;

    final title = _text(event.title);
    final body = _text(event.body);
    if (title == null && body == null) return null;

    final action = DeepLinkMapper.route(event.raw, isActiveTrip: isActiveTrip);
    var destination = action is Navigate ? action.path : null;
    if (destination != null && isWithin(currentPath, destination)) {
      if (event is! AccountStatusEvent) return null;
      destination = null;
    }

    return ForegroundNotice(
      title: title ?? body!,
      body: title == null ? null : body,
      destination: destination,
    );
  }

  static bool isWithin(String currentPath, String destination) =>
      currentPath == destination || currentPath.startsWith('$destination/');

  static String? _text(String? raw) {
    final text = raw?.trim();
    return text == null || text.isEmpty ? null : text;
  }
}

class ForegroundBanner {
  static const Duration duration = Duration(seconds: 4);
  static const String open = GarajiStrings.view;
  static const String dismiss = GarajiStrings.close;

  Timer? _timer;
  ScaffoldMessengerState? _messenger;

  void show(
    ScaffoldMessengerState messenger,
    ForegroundNotice notice, {
    void Function(String path)? onOpen,
  }) {
    hide();
    _messenger = messenger;
    final destination = notice.destination;

    void follow() {
      hide();
      if (destination != null) onOpen?.call(destination);
    }

    messenger.showMaterialBanner(
      MaterialBanner(
        elevation: 1,
        leading: const Icon(Icons.notifications_active_outlined),
        content: Semantics(
          button: destination != null,
          child: InkWell(
            onTap: destination == null ? null : follow,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notice.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                if (notice.body != null) ...[
                  const SizedBox(height: GarajiSpacing.xs),
                  Text(notice.body!),
                ],
              ],
            ),
          ),
        ),
        actions: [
          if (destination != null) TextButton(onPressed: follow, child: const Text(open)),
          TextButton(onPressed: hide, child: const Text(dismiss)),
        ],
      ),
    );
    if (destination != null) _timer = Timer(duration, hide);
  }

  void hide() {
    _timer?.cancel();
    _timer = null;
    _messenger?.clearMaterialBanners();
    _messenger = null;
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
    _messenger = null;
  }
}
