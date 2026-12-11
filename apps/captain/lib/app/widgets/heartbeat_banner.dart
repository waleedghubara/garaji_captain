import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../features/presence/presence_health.dart';
import '../../features/presence/presence_providers.dart';

class HeartbeatBanner extends ConsumerWidget {
  const HeartbeatBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final health = ref.watch(heartbeatHealthProvider);
    if (health != HeartbeatHealth.reconnecting) return const SizedBox.shrink();

    final queued = ref.watch(presenceStatusProvider).value?.queued ?? 0;

    return Padding(
      padding: const EdgeInsets.only(top: GarajiSpacing.sm),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: GarajiSpacing.md,
          vertical: GarajiSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: context.palette.warning,
          borderRadius: GarajiRadii.cardRadius,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(context.palette.onStatus),
              ),
            ),
            const SizedBox(width: GarajiSpacing.sm),
            Expanded(
              child: Text(
                queued > 0
                    ? 'إعادة الاتصال… ($queued نقطة بانتظار الإرسال)'
                    : 'إعادة الاتصال…',
                style: TextStyle(
                  color: context.palette.onStatus,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
