import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import 'vehicle_policy.dart';
import 'vehicles_provider.dart';
import 'widgets/vehicle_card.dart';

class VehiclesScreen extends ConsumerWidget {
  const VehiclesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicles = ref.watch(vehiclesProvider);
    final now = ref.read(serverClockProvider).now();
    final current = vehicles.value ?? const <Vehicle>[];
    final hasVehicle = current.any((vehicle) => vehicle.isActive);
    final banner = VehiclePolicy.replacementBanner(current);

    return Scaffold(
      appBar: AppBar(title: const Text('المركبات')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _add(context, current),
        icon: Icon(hasVehicle ? Icons.swap_horiz : Icons.add),
        label: Text(hasVehicle ? 'تبديل المركبة' : 'إضافة مركبة'),
      ),
      body: vehicles.when(
        loading: () => const SkeletonList(itemHeight: 140),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(vehiclesProvider),
        ),
        data: (items) => RefreshIndicator(
          onRefresh: () => _refresh(context, ref),
          child: items.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.6,
                      child: const EmptyState(
                        title: 'لا توجد مركبة مسجّلة',
                        message:
                            'أضف مركبتك بصورها ليراجعها الفريق، ثمّ تستطيع الاتصال.',
                        icon: Icons.directions_car_outlined,
                      ),
                    ),
                  ],
                )
              : ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(
                    GarajiSpacing.lg,
                    GarajiSpacing.lg,
                    GarajiSpacing.lg,
                    96,
                  ),
                  children: [
                    if (banner != null)
                      Card(
                        margin: const EdgeInsets.only(bottom: GarajiSpacing.md),
                        child: ListTile(
                          leading: const Icon(Icons.swap_horiz),
                          title: Text(banner, style: GarajiText.body2),
                        ),
                      ),
                    for (final vehicle in items)
                      VehicleCard(
                        vehicle: vehicle,
                        now: now,
                        onAction: (action) =>
                            _onAction(context, ref, vehicle, action),
                      ),
                  ],
                ),
        ),
      ),
    );
  }

  Future<void> _add(BuildContext context, List<Vehicle> vehicles) async {
    final notice = VehiclePolicy.replaceNotice(vehicles);
    if (notice != null) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('تبديل المركبة؟'),
          content: Text(notice),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('تراجع'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('متابعة'),
            ),
          ],
        ),
      );
      if (confirmed != true || !context.mounted) return;
    }
    await context.push(Routes.vehicleNew);
  }

  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    final error = await ref.read(vehiclesProvider.notifier).refresh();
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    }
  }

  Future<void> _onAction(
    BuildContext context,
    WidgetRef ref,
    Vehicle vehicle,
    VehicleCardAction action,
  ) async {
    switch (action) {
      case VehicleCardAction.edit:
        await context.push(Routes.vehicleEdit(vehicle.id));
      case VehicleCardAction.setDefault:
        await _setDefault(context, ref, vehicle);
      case VehicleCardAction.delete:
        await _delete(context, ref, vehicle);
    }
  }

  Future<void> _setDefault(
    BuildContext context,
    WidgetRef ref,
    Vehicle vehicle,
  ) async {
    final blocked = VehiclePolicy.setDefaultBlockedReason(vehicle);
    if (blocked != null) {
      _snack(context, blocked);
      return;
    }

    final outcome = await ref.read(vehiclesProvider.notifier).setDefault(vehicle);
    if (!context.mounted) return;
    _snack(
      context,
      switch (outcome) {
        VehicleDefaultSet() => 'صارت ${vehicle.displayName} مركبتك الافتراضية',
        VehicleRejected(:final messageAr) => messageAr,
        VehicleSaved() || VehicleDeleted() => '',
      },
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Vehicle vehicle,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف المركبة؟'),
        content: Text(
          'ستُزال ${vehicle.displayName} (${vehicle.plateNumber}) من مركباتك. '
          'لا يمكن حذف مركبةٍ تعمل بها الآن.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('تراجع'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: context.palette.error),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final outcome = await ref.read(vehiclesProvider.notifier).delete(vehicle.id);
    if (!context.mounted) return;
    _snack(
      context,
      switch (outcome) {
        VehicleDeleted() => 'تم حذف المركبة',
        VehicleRejected(:final messageAr) => messageAr,
        VehicleSaved() || VehicleDefaultSet() => '',
      },
    );
  }

  void _snack(BuildContext context, String message) {
    if (message.isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
