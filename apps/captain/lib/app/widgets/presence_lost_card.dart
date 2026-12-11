import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../features/home/captain_status_provider.dart';
import '../../features/presence/permission_flow.dart';
import '../../features/presence/presence_permissions.dart';
import '../../features/presence/presence_providers.dart';
import '../../features/presence/presence_reconciliation.dart';
import '../../features/presence/presence_service.dart';

class PresenceLostCard extends ConsumerWidget {
  const PresenceLostCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(presenceReconciliationProvider) !=
        PresenceAction.showLostCard) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: GarajiSpacing.sm),
      child: Material(
        color: context.palette.error,
        borderRadius: GarajiRadii.cardRadius,
        child: InkWell(
          borderRadius: GarajiRadii.cardRadius,
          onTap: () => _reconnect(context, ref),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: GarajiSpacing.md,
              vertical: GarajiSpacing.sm,
            ),
            child: Row(
              children: [
                Icon(Icons.gps_off, color: context.palette.onStatus, size: 18),
                SizedBox(width: GarajiSpacing.sm),
                Expanded(
                  child: Text(
                    'تم فقدان الاتصال — اضغط للاتصال',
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
      ),
    );
  }

  Future<void> _reconnect(BuildContext context, WidgetRef ref) async {
    final gate = ref.read(presencePermissionGateProvider);
    final step = await gate.ensure(
      auth: ref.read(authStateProvider),
      showRationale: () => showLocationRationale(context),
    );
    ref.invalidate(presencePermissionsProvider);

    if (!context.mounted) return;

    if (!PermissionFlow.canGoOnline(step)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('يلزم إذن الموقع لاستئناف استقبال الطلبات.'),
          action: SnackBarAction(
            label: 'الإعدادات',
            onPressed: () => gate.openSettings(),
          ),
        ),
      );
      return;
    }

    final server = ref.read(captainStatusProvider).value;
    final token = ref.read(garajiCoreProvider).tokenStorage.cachedToken;
    if (server == null || token == null || token.isEmpty) return;

    await ref.read(presenceServiceProvider).start(
          PresenceConfig(
            token: token,
            baseUrl: ref.read(appEnvironmentProvider).apiBaseUrl,
            mode: server.mode.value,
            tripId: server.currentTripId,
          ),
        );
    await ref.read(presenceStatusProvider.notifier).refresh();
  }
}
