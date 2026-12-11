import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../captain_status_provider.dart';

class ActiveTripBanner extends ConsumerWidget {
  const ActiveTripBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripId = ref.watch(captainStatusProvider).value?.currentTripId;
    if (tripId == null) return const SizedBox.shrink();

    return Material(
      color: context.palette.statusActive,
      borderRadius: GarajiRadii.cardRadius,
      child: InkWell(
        borderRadius: GarajiRadii.cardRadius,
        onTap: () => context.go(Routes.trip(tripId)),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: GarajiSpacing.md,
            vertical: GarajiSpacing.sm,
          ),
          child: Row(
            children: [
              Icon(Icons.navigation, color: context.palette.onStatus, size: 18),
              SizedBox(width: GarajiSpacing.sm),
              Expanded(
                child: Text(
                  'لديك رحلة نشطة — اضغط للعودة إليها',
                  style: TextStyle(
                    color: context.palette.onStatus,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Icon(Icons.chevron_right, color: context.palette.onStatus),
            ],
          ),
        ),
      ),
    );
  }
}
