import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../presence/permission_flow.dart';
import '../../presence/presence_permissions.dart';
import '../../presence/presence_providers.dart';
import '../captain_status_provider.dart';
import '../go_online_policy.dart';
import 'go_online_sheets.dart';

class ModeSwitch extends ConsumerWidget {
  const ModeSwitch({super.key});

  static Key cardKey(CaptainMode mode) => ValueKey('mode-card-${mode.name}');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(captainStatusProvider);
    final value = status.value;
    final phase = ref.watch(modePhaseProvider);

    if (value == null) {
      return const Padding(
        padding: EdgeInsets.all(GarajiSpacing.lg),
        child: LinearProgressIndicator(),
      );
    }

    final allowed = GoOnlinePolicy.allowedModes(ref.watch(captainVehiclesProvider).value ?? const []);
    final switching = phase == ModePhase.switching;
    final locked = phase == ModePhase.locked;
    final canGoOnline = value.account.canGoOnline;

    final selected =
        value.mode == CaptainMode.unknown ? CaptainMode.offline : value.mode;

    void pick(CaptainMode next) {
      if (next == selected) return;
      if (next.isOnline && !canGoOnline) {
        _explainWhyBlocked(context, ref, value.account);
        return;
      }
      unawaited(_select(context, ref, next));
    }

    Widget card(CaptainMode mode) => Expanded(
          child: _ModeCard(
            key: cardKey(mode),
            mode: mode,
            selected: mode == selected,
            onTap: switching || locked ? null : () => pick(mode),
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _StatusCard(status: value),
        const SizedBox(height: GarajiSpacing.md),
        if (switching)
          const Padding(
            padding: EdgeInsets.only(bottom: GarajiSpacing.xs),
            child: LinearProgressIndicator(minHeight: 2),
          ),
        Row(
          children: [
            card(CaptainMode.offline),
            for (final mode in onlineModes)
              if (allowed.contains(mode) || mode == selected) ...[
                const SizedBox(width: GarajiSpacing.sm),
                card(mode),
              ],
          ],
        ),
        if (locked)
          Padding(
            padding: const EdgeInsets.only(top: GarajiSpacing.sm),
            child: Text(
              'لا يمكن تغيير الوضع أثناء رحلة نشطة',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          )
        else if (value.isOnline && !switching) ...[
          const SizedBox(height: GarajiSpacing.md),
          _ChangeRow(
            label: value.mode == CaptainMode.seats
                ? 'تغيير المسار أو المقاعد أو المركبة'
                : 'تغيير المركبة',
            onTap: () => unawaited(_select(context, ref, value.mode)),
          ),
        ],
      ],
    );
  }

  Future<void> _select(
    BuildContext context,
    WidgetRef ref,
    CaptainMode next,
  ) async {
    final notifier = ref.read(captainStatusProvider.notifier);
    ModeChangeResult result;

    switch (next) {
      case CaptainMode.offline:
        if (!await confirmGoOffline(context)) return;
        result = await notifier.setMode(CaptainMode.offline);

      case CaptainMode.fullCar:
        final vehicleId = await showGoOnlineFullCarSheet(context);
        if (vehicleId == null || !context.mounted) return;
        if (!await _ensurePermissions(context, ref)) return;
        result = await notifier.setMode(
          CaptainMode.fullCar,
          vehicleId: vehicleId,
        );

      case CaptainMode.seats:
        final choice = await showGoOnlineSeatsSheet(context);
        if (choice == null || !context.mounted) return;
        if (!await _ensurePermissions(context, ref)) return;
        result = await notifier.setMode(
          CaptainMode.seats,
          vehicleId: choice.vehicleId,
          seatsFromGovernorateId: choice.fromGovernorateId,
          seatsToGovernorateId: choice.toGovernorateId,
          seatsOffered: choice.seatsOffered,
          frontSeatOffered: choice.frontSeatOffered,
        );

      case CaptainMode.unknown:
        return;
    }

    if (!context.mounted || result is ModeChanged) return;
    _report(context, result as ModeRejected);
  }

  Future<bool> _ensurePermissions(BuildContext context, WidgetRef ref) async {
    final gate = ref.read(presencePermissionGateProvider);
    final step = await gate.ensure(
      auth: ref.read(authStateProvider),
      showRationale: () => showLocationRationale(context),
    );

    ref.invalidate(presencePermissionsProvider);
    if (PermissionFlow.canGoOnline(step)) return true;
    if (!context.mounted) return false;

    _explainStep(context, gate, step);
    return false;
  }

  void _explainStep(
    BuildContext context,
    PresencePermissionGate gate,
    PermissionStep step,
  ) {
    final (message, action) = switch (step) {
      PermissionStep.rationale => ('لن تصلك طلبات بلا إذن الموقع.', false),
      PermissionStep.enableLocationServices =>
        ('خدمة الموقع مطفأة على الجهاز — شغّلها ثمّ أعد المحاولة.', true),
      PermissionStep.openSettings || PermissionStep.always => (
          'افتح الإعدادات واختر «السماح طوال الوقت» في أذونات الموقع.',
          true,
        ),
      PermissionStep.notifications => (
          'بلا إذن الإشعارات لن تصلك تنبيهات الطلبات.',
          true,
        ),
      PermissionStep.fullScreenIntent => (
          'فعّل «الإشعارات ملء الشاشة» ليظهر الطلب وأنت تقود.',
          true,
        ),
      PermissionStep.blocked || PermissionStep.whileInUse ||
      PermissionStep.ready =>
        ('تعذّر تفعيل الموقع — راجع أذونات التطبيق.', true),
    };

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 6),
        action: action
            ? SnackBarAction(
                label: 'الإعدادات',
                onPressed: () => unawaited(
                  step == PermissionStep.enableLocationServices
                      ? gate.openLocationSettings()
                      : gate.openSettings(),
                ),
              )
            : null,
      ),
    );
  }

  void _report(BuildContext context, ModeRejected rejection) {
    switch (rejection.kind) {
      case ModeRejection.wallet:
        unawaited(
          showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('محفظتك مقفلة'),
              content: Text(rejection.messageAr),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('لاحقاً'),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    context.go(Routes.wallet);
                  },
                  child: const Text('شحن المحفظة'),
                ),
              ],
            ),
          ),
        );

      case ModeRejection.account:
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(rejection.messageAr)));
        context.go(Routes.accountStatus);

      case ModeRejection.locked:
      case ModeRejection.validation:
      case ModeRejection.network:
      case ModeRejection.other:
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(rejection.messageAr)));
    }
  }

  void _explainWhyBlocked(
    BuildContext context,
    WidgetRef ref,
    CaptainAccountState account,
  ) {
    if (account.isWalletLocked) {
      _report(
        context,
        const ModeRejected(
          ModeRejection.wallet,
          'محفظتك مقفلة — سدّد الدين لتعود للعمل.',
        ),
      );
      return;
    }

    _report(
      context,
      ModeRejected(
        ModeRejection.account,
        account.isSuspended ? 'حسابك موقوف مؤقتاً.' : 'حسابك قيد المراجعة.',
      ),
    );
  }
}

class _StatusCard extends ConsumerWidget {
  const _StatusCard({required this.status});

  final CaptainStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicles = ref.watch(captainVehiclesProvider).value ?? const [];
    final governorates = ref.watch(appConfigProvider).governorates;

    String? nameOf(int? id) {
      if (id == null) return null;
      for (final governorate in governorates) {
        if (governorate.id == id) return governorate.nameAr;
      }
      return null;
    }

    Vehicle? vehicleOf(int? id) {
      if (id == null) return null;
      for (final vehicle in vehicles) {
        if (vehicle.id == id) return vehicle;
      }
      return null;
    }

    final online = status.isOnline;
    final seats = status.mode == CaptainMode.seats;
    final vehicle = vehicleOf(status.vehicleId);
    final fromName = nameOf(status.seatsFromGovernorateId);
    final toName = nameOf(status.seatsToGovernorateId);

    final offered = seats ? status.seatsOffered : null;
    final frontNote = seats && status.frontSeatOffered == false ? '، بلا الأمامي' : '';
    final title = online
        ? [
            'متصل',
            if (!seats) 'سيارة كاملة' else if (offered != null) 'مقاعد ($offered$frontNote)' else 'مقاعد',
            if (vehicle != null) vehicle.displayName,
          ].join(' — ')
        : 'أنت غير متصل';
    final route = online && seats && fromName != null && toName != null
        ? '$fromName ← $toName'
        : null;
    final plate = online ? vehicle?.plateNumber : null;

    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final background = online ? colors.primary : context.appSurfaceAlt;
    final foreground = online ? colors.onPrimary : colors.onSurface;

    return Semantics(
      container: true,
      excludeSemantics: true,
      label: GoOnlinePolicy.describe(
        status,
        vehicle: vehicle,
        fromName: fromName,
        toName: toName,
      ),
      child: Container(
        padding: const EdgeInsets.all(GarajiSpacing.lg),
        decoration: BoxDecoration(
          color: background,
          borderRadius: GarajiRadii.cardRadius,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleSmall?.copyWith(
                      color: foreground,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (route != null || plate != null) ...[
                    const SizedBox(height: GarajiSpacing.sm),
                    SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: GarajiSpacing.sm,
                        runSpacing: GarajiSpacing.sm,
                        children: [
                          if (route != null)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.place_outlined, size: 18, color: foreground),
                                const SizedBox(width: GarajiSpacing.xs),
                                Flexible(
                                  child: Text(
                                    route,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: text.bodyLarge?.copyWith(
                                      color: foreground,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          if (plate != null)
                            _PlateChip(
                              plate: plate,
                              background: foreground,
                              foreground: background,
                            ),
                        ],
                      ),
                    ),
                  ] else if (!online) ...[
                    const SizedBox(height: GarajiSpacing.xs),
                    Text(
                      'اختر وضعاً لتبدأ باستقبال الطلبات',
                      style: text.bodySmall?.copyWith(color: context.appMuted),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: GarajiSpacing.md),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: foreground.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                !online
                    ? Icons.link_off_rounded
                    : seats
                        ? Icons.route_rounded
                        : Icons.directions_car_rounded,
                color: foreground,
                size: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlateChip extends StatelessWidget {
  const _PlateChip({
    required this.plate,
    required this.background,
    required this.foreground,
  });

  final String plate;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.sm,
        vertical: GarajiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(GarajiRadii.button),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.confirmation_number_outlined, size: 16, color: foreground),
          const SizedBox(width: GarajiSpacing.xs),
          Text(
            plate,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.mode,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final CaptainMode mode;
  final bool selected;

  final VoidCallback? onTap;

  static const Map<CaptainMode, String> _labels = {
    CaptainMode.offline: 'غير متصل',
    CaptainMode.fullCar: 'سيارة كاملة',
    CaptainMode.seats: 'مقاعد',
  };

  static const Map<CaptainMode, IconData> _icons = {
    CaptainMode.offline: Icons.link_off_rounded,
    CaptainMode.fullCar: Icons.directions_car_outlined,
    CaptainMode.seats: Icons.event_seat_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = selected ? colors.onPrimary : colors.onSurface;
    const shape = RoundedRectangleBorder(borderRadius: GarajiRadii.cardRadius);

    return Semantics(
      button: true,
      selected: selected,
      enabled: onTap != null,
      child: Opacity(
        opacity: onTap == null && !selected ? 0.45 : 1,
        child: Material(
          color: selected ? colors.primary : colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: GarajiRadii.cardRadius,
            side: BorderSide(
              color: selected ? colors.primary : context.appBorder,
              width: 1.2,
            ),
          ),
          child: InkWell(
            customBorder: shape,
            onTap: onTap,
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: GarajiSpacing.lg,
                    horizontal: GarajiSpacing.sm,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_icons[mode], size: 30, color: foreground),
                      const SizedBox(height: GarajiSpacing.sm),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          _labels[mode]!,
                          maxLines: 1,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: foreground,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (selected)
                  PositionedDirectional(
                    top: GarajiSpacing.sm,
                    end: GarajiSpacing.sm,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: colors.onPrimary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.check_rounded, size: 16, color: colors.primary),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChangeRow extends StatelessWidget {
  const _ChangeRow({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(GarajiRadii.button),
      side: BorderSide(color: context.appBorder),
    );

    return Material(
      color: colors.surface,
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: GarajiSpacing.lg,
            vertical: GarajiSpacing.md,
          ),
          child: Row(
            children: [
              Icon(Icons.shuffle_rounded, color: colors.onSurface),
              const SizedBox(width: GarajiSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colors.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              Icon(Icons.chevron_right, color: context.appMuted),
            ],
          ),
        ),
      ),
    );
  }
}
