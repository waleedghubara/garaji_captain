import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../vehicle_policy.dart';

enum VehicleCardAction { edit, setDefault, delete }

class VehicleCard extends ConsumerWidget {
  const VehicleCard({
    required this.vehicle,
    required this.now,
    required this.onAction,
    super.key,
  });

  final Vehicle vehicle;
  final DateTime now;
  final void Function(VehicleCardAction action) onAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final typeName = VehiclePolicy.typeName(vehicle, config);
    final seats = VehiclePolicy.seats(vehicle, config);
    final insurance = VehiclePolicy.expiryWarning(vehicle, now: now);
    final notes = VehiclePolicy.adminNotesToShow(vehicle);
    final services = VehiclePolicy.servicesLine(vehicle);

    return Card(
      margin: const EdgeInsets.only(bottom: GarajiSpacing.md),
      child: InkWell(
        borderRadius: GarajiRadii.cardRadius,
        onTap: () => onAction(VehicleCardAction.edit),
        onLongPress: () => onAction(VehicleCardAction.setDefault),
        child: Padding(
          padding: const EdgeInsets.all(GarajiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Photo(url: vehicle.vehicleImage),
                  const SizedBox(width: GarajiSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vehicle.year == null
                              ? vehicle.displayName
                              : '${vehicle.displayName} ${vehicle.year}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          vehicle.plateNumber,
                          textDirection: TextDirection.ltr,
                          textAlign: TextAlign.right,
                          style: GarajiText.number.copyWith(fontSize: 15),
                        ),
                        Text(
                          [
                            ?typeName,
                            if (seats != null) '$seats مقاعد',
                            if ((vehicle.color ?? '').isNotEmpty) vehicle.color!,
                          ].join(' · '),
                          style: GarajiText.caption
                              .copyWith(color: context.appMuted),
                        ),
                        if (services != null)
                          Text(
                            services,
                            style: GarajiText.caption.copyWith(fontWeight: FontWeight.w700),
                          ),
                      ],
                    ),
                  ),
                  PopupMenuButton<VehicleCardAction>(
                    tooltip: 'خيارات',
                    onSelected: onAction,
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: VehicleCardAction.edit,
                        child: Text('تعديل'),
                      ),
                      PopupMenuItem(
                        value: VehicleCardAction.setDefault,
                        enabled: VehiclePolicy.canSetDefault(vehicle),
                        child: const Text('تعيين افتراضية'),
                      ),
                      const PopupMenuItem(
                        value: VehicleCardAction.delete,
                        child: Text('حذف'),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: GarajiSpacing.sm),
              Wrap(
                spacing: GarajiSpacing.sm,
                runSpacing: GarajiSpacing.xs,
                children: [
                  StatusChip.approval(vehicle.status),
                  if (vehicle.isDefault)
                    StatusChip(
                      label: 'افتراضية',
                      color: context.palette.info,
                      icon: Icons.star,
                    ),
                  if (insurance != null)
                    StatusChip(
                      label: insurance,
                      color: context.palette.warning,
                      icon: Icons.shield_outlined,
                    ),
                ],
              ),
              if (notes != null) ...[
                const SizedBox(height: GarajiSpacing.sm),
                Container(
                  padding: const EdgeInsets.all(GarajiSpacing.md),
                  decoration: BoxDecoration(
                    color: context.palette.error.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(GarajiRadii.sm),
                  ),
                  child: Text(
                    'ملاحظة الإدارة: $notes',
                    style: GarajiText.body2.copyWith(color: context.palette.error),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final placeholder = ColoredBox(
      color: context.appSurfaceAlt,
      child: Icon(Icons.directions_car_outlined, color: context.appMuted),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(GarajiRadii.sm),
      child: SizedBox(
        width: 72,
        height: 72,
        child: (url == null || url!.isEmpty)
            ? placeholder
            : CachedNetworkImage(
                imageUrl: url!,
                fit: BoxFit.cover,
                placeholder: (_, _) => placeholder,
                errorWidget: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}
