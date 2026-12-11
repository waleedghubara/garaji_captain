import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../chat/chat_provider.dart';

class ChatIconButton extends ConsumerWidget {
  const ChatIconButton({
    required this.tripId,
    required this.rideId,
    required this.riderName,
    this.rideStatus,
    super.key,
  });

  final int tripId;
  final int rideId;
  final String riderName;
  final RideStatus? rideStatus;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(chatProvider(rideId)).value?.unread ?? 0;

    return IconButton(
      tooltip: 'الدردشة',
      onPressed: () => context.push(
        Uri(
          path: Routes.chat(tripId, rideId),
          queryParameters: {
            'name': riderName,
            if (rideStatus != null) 'status': rideStatus!.value,
          },
        ).toString(),
      ),
      icon: Badge(
        isLabelVisible: unread > 0,
        label: Text('$unread'),
        child: const Icon(Icons.forum_outlined),
      ),
    );
  }
}
