import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../captain_status_provider.dart';
import '../go_online_policy.dart';
import '../seat_route_price_provider.dart';
import '../suggested_governorate_provider.dart';

typedef SeatsChoice = ({
  int vehicleId,
  int fromGovernorateId,
  int toGovernorateId,
  int seatsOffered,
  bool? frontSeatOffered,
});

Future<int?> showGoOnlineFullCarSheet(BuildContext context) =>
    showGoOnlineVehicleSheet(context, CaptainMode.fullCar);

Future<int?> showGoOnlineVehicleSheet(BuildContext context, CaptainMode mode) =>
    showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _FullCarSheet(mode: mode),
    );

Future<SeatsChoice?> showGoOnlineSeatsSheet(BuildContext context) =>
    showModalBottomSheet<SeatsChoice>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const _SeatsSheet(),
    );

Future<bool> confirmGoOffline(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('إيقاف الاتصال؟'),
      content: const Text('لن تصلك طلبات رحلات حتى تتصل مجدداً.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('تراجع'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('إيقاف'),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

class _FullCarSheet extends ConsumerStatefulWidget {
  const _FullCarSheet({required this.mode});

  final CaptainMode mode;

  @override
  ConsumerState<_FullCarSheet> createState() => _FullCarSheetState();
}

class _FullCarSheetState extends ConsumerState<_FullCarSheet> {
  int? _vehicleId;
  bool _touched = false;

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(captainVehiclesProvider);
    final current = ref.watch(captainStatusProvider).value?.vehicleId;
    final items = vehicles.value ?? const <Vehicle>[];

    final selected = _touched
        ? _vehicleId
        : GoOnlinePolicy.preselectedVehicle(items, currentVehicleId: current, mode: widget.mode);

    return BottomSheetScaffold(
      title: 'الاتصال — ${StatusLabels.captainMode(widget.mode)}',
      actions: [
        SecondaryButton(
          label: 'تراجع',
          onPressed: () async => Navigator.of(context).pop(),
        ),
        PrimaryButton(
          label: 'اتصل الآن',
          onPressed: selected == null
              ? null
              : () async => Navigator.of(context).pop(selected),
        ),
      ],
      child: vehicles.when(
        loading: () => const _Loading(),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(captainVehiclesProvider),
        ),
        data: (items) => _VehiclePicker(
          vehicles: items,
          mode: widget.mode,
          selected: selected,
          onChanged: (value) => setState(() {
            _touched = true;
            _vehicleId = value;
          }),
        ),
      ),
    );
  }
}

class _SeatsSheet extends ConsumerStatefulWidget {
  const _SeatsSheet();

  @override
  ConsumerState<_SeatsSheet> createState() => _SeatsSheetState();
}

class _SeatsSheetState extends ConsumerState<_SeatsSheet> {
  int? _vehicleId;
  int? _from;
  int? _to;
  int? _seats;
  bool? _front;
  bool _touchedVehicle = false;
  bool _touchedFrom = false;
  bool _touchedFront = false;

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(captainVehiclesProvider);
    final status = ref.watch(captainStatusProvider).value;
    final items = vehicles.value ?? const <Vehicle>[];
    final governorates = ref
        .watch(appConfigProvider)
        .governorates
        .where((governorate) => governorate.isActive)
        .toList();

    final suggested = ref.watch(suggestedGovernorateProvider).value;
    final from = _touchedFrom ? _from : (suggested ?? _from);
    final selectedVehicle = _touchedVehicle
        ? _vehicleId
        : GoOnlinePolicy.preselectedVehicle(
            items,
            currentVehicleId: status?.vehicleId,
            mode: CaptainMode.seats,
          );

    Vehicle? vehicle;
    for (final item in GoOnlinePolicy.eligible(items, mode: CaptainMode.seats)) {
      if (item.id == selectedVehicle) vehicle = item;
    }
    final seatsOptions =
        vehicle == null ? const <int>[] : GoOnlinePolicy.seatsOptions(vehicle);
    final seats = vehicle == null
        ? null
        : seatsOptions.contains(_seats)
            ? _seats
            : GoOnlinePolicy.preselectedSeats(
                vehicle,
                currentVehicleId: status?.vehicleId,
                currentSeats: status?.seatsOffered,
              );

    final partial = seats != null && seatsOptions.isNotEmpty && seats < seatsOptions.first;
    final front = !partial
        ? null
        : _touchedFront
            ? _front
            : (status?.mode == CaptainMode.seats &&
                    status?.vehicleId == vehicle?.id &&
                    status?.seatsOffered == seats
                ? status?.frontSeatOffered
                : null);

    final blocker = GoOnlinePolicy.validate(
          mode: CaptainMode.seats,
          vehicleId: selectedVehicle,
          fromGovernorateId: from,
          toGovernorateId: _to,
        ) ??
        (partial && front == null ? FrontSeatCopy.required : null);

    return BottomSheetScaffold(
      title: 'الاتصال — مقاعد',
      actions: [
        SecondaryButton(
          label: 'تراجع',
          onPressed: () async => Navigator.of(context).pop(),
        ),
        PrimaryButton(
          label: 'اتصل الآن',
          onPressed: blocker != null || seats == null
              ? null
              : () async => Navigator.of(context).pop((
                    vehicleId: selectedVehicle!,
                    fromGovernorateId: from!,
                    toGovernorateId: _to!,
                    seatsOffered: seats,
                    frontSeatOffered: partial ? front : null,
                  )),
        ),
      ],
      child: vehicles.when(
        loading: () => const _Loading(),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(captainVehiclesProvider),
        ),
        data: (items) => ListView(
          shrinkWrap: true,
          children: [
            _GovernorateField(
              label: 'من',
              value: from,
              governorates: governorates,
              onChanged: (value) => setState(() {
                _touchedFrom = true;
                _from = value;
                if (_to == value) _to = null;
              }),
            ),
            const SizedBox(height: GarajiSpacing.sm),
            _GovernorateField(
              label: 'إلى',
              value: _to,
              governorates: governorates
                  .where((governorate) => governorate.id != from)
                  .toList(),
              onChanged: (value) => setState(() => _to = value),
            ),
            if (from != null && _to != null && from != _to) ...[
              const SizedBox(height: GarajiSpacing.sm),
              SeatRoutePriceLine(fromGovernorateId: from, toGovernorateId: _to!),
            ],
            const SizedBox(height: GarajiSpacing.lg),
            _VehiclePicker(
              vehicles: items,
              mode: CaptainMode.seats,
              selected: selectedVehicle,
              onChanged: (value) => setState(() {
                _touchedVehicle = true;
                _vehicleId = value;
              }),
            ),
            if (vehicle != null && seats != null) ...[
              const SizedBox(height: GarajiSpacing.lg),
              _SeatsOfferedPicker(
                options: seatsOptions,
                selected: seats,
                servesFullCar: vehicle.serves(CaptainMode.fullCar),
                onChanged: (value) => setState(() => _seats = value),
              ),
              if (partial) ...[
                const SizedBox(height: GarajiSpacing.lg),
                _FrontSeatPicker(
                  selected: front,
                  onChanged: (value) => setState(() {
                    _touchedFront = true;
                    _front = value;
                  }),
                ),
              ],
            ],
            if (blocker != null) ...[
              const SizedBox(height: GarajiSpacing.sm),
              Text(
                blocker,
                style: TextStyle(color: context.palette.error),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class SeatsOfferedCopy {
  const SeatsOfferedCopy._();

  static const String fullCarToo =
      'تصلك أيضاً طلبات «سيارة كاملة» على هذا المسار ما دامت سيارتك فارغة.';

  static String hint({required int selected, required int all, required bool servesFullCar}) {
    if (selected == all && servesFullCar) return fullCarToo;
    final offered = 'المعروض للركّاب: ${GoOnlinePolicy.seatsLabel(selected)}';
    return selected != all && servesFullCar
        ? '$offered — ولا تصلك طلبات «سيارة كاملة».'
        : '$offered.';
  }
}

class _SeatsOfferedPicker extends StatelessWidget {
  const _SeatsOfferedPicker({
    required this.options,
    required this.selected,
    required this.servesFullCar,
    required this.onChanged,
  });

  final List<int> options;
  final int selected;

  final bool servesFullCar;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final all = options.first;
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('المقاعد المعروضة', style: text.labelLarge),
        const SizedBox(height: GarajiSpacing.sm),
        Wrap(
          spacing: GarajiSpacing.sm,
          runSpacing: GarajiSpacing.sm,
          children: [
            for (final count in options)
              ChoiceChip(
                label: Text(count == all ? 'الكل ($count)' : '$count'),
                selected: count == selected,
                onSelected: (_) => onChanged(count),
              ),
          ],
        ),
        const SizedBox(height: GarajiSpacing.sm),
        Text(
          SeatsOfferedCopy.hint(selected: selected, all: all, servesFullCar: servesFullCar),
          style: text.bodySmall?.copyWith(color: context.appMuted),
        ),
      ],
    );
  }
}

class FrontSeatCopy {
  const FrontSeatCopy._();

  static const String title = 'المقعد الأمامي';
  static const String available = 'متوفر';
  static const String unavailable = 'غير متوفر';
  static const String required = 'حدّد هل المقعد الأمامي متوفر';
  static const String availableHint = 'تصلك طلبات «المقعد الأمامي» بسعرها الأعلى.';
  static const String unavailableHint = 'لا تصلك طلبات «المقعد الأمامي»، وتصلك بقية المقاعد.';

  static String price({required int seat, required int front}) =>
      'سعر المقعد على هذا المسار: ${Money.iqd(seat)} — الأمامي: ${Money.iqd(front)}';

  static String tierPrice(SeatTierPrice tier) =>
      '${tier.nameAr}: ${Money.iqd(tier.seatPrice)} — الأمامي: ${Money.iqd(tier.frontSeatPrice)}';

  static const String noPrice = 'لا يوجد سعر لنوع مركبتك على هذا المسار بعد.';
  static const String loading = 'جارِ جلب سعر المقعد…';
}

class _FrontSeatPicker extends StatelessWidget {
  const _FrontSeatPicker({required this.selected, required this.onChanged});

  final bool? selected;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(FrontSeatCopy.title, style: text.labelLarge),
        const SizedBox(height: GarajiSpacing.sm),
        Wrap(
          spacing: GarajiSpacing.sm,
          children: [
            ChoiceChip(
              label: const Text(FrontSeatCopy.available),
              selected: selected == true,
              onSelected: (_) => onChanged(true),
            ),
            ChoiceChip(
              label: const Text(FrontSeatCopy.unavailable),
              selected: selected == false,
              onSelected: (_) => onChanged(false),
            ),
          ],
        ),
        if (selected != null) ...[
          const SizedBox(height: GarajiSpacing.sm),
          Text(
            selected! ? FrontSeatCopy.availableHint : FrontSeatCopy.unavailableHint,
            style: text.bodySmall?.copyWith(color: context.appMuted),
          ),
        ],
      ],
    );
  }
}

class SeatRoutePriceLine extends ConsumerWidget {
  const SeatRoutePriceLine({
    super.key,
    required this.fromGovernorateId,
    required this.toGovernorateId,
  });

  final int fromGovernorateId;
  final int toGovernorateId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final price = ref.watch(seatRoutePriceProvider((fromGovernorateId, toGovernorateId)));
    final text = Theme.of(context).textTheme;
    final muted = text.bodySmall?.copyWith(color: context.appMuted);

    return price.when(
      loading: () => Text(FrontSeatCopy.loading, style: muted),
      error: (error, _) => error is ApiException && error.errorCode == ErrorCodes.noPriceForRoute
          ? Text(FrontSeatCopy.noPrice, style: muted)
          : const SizedBox.shrink(),
      data: (value) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (value.tiers.isEmpty)
            Text(
              FrontSeatCopy.price(seat: value.seatPrice, front: value.frontSeatPrice),
              style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            )
          else ...[
            Text('سعر المقعد على هذا المسار', style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
            for (final tier in value.tiers) Text(FrontSeatCopy.tierPrice(tier), style: text.bodyMedium),
          ],
        ],
      ),
    );
  }
}

class _GovernorateField extends StatelessWidget {
  const _GovernorateField({
    required this.label,
    required this.value,
    required this.governorates,
    required this.onChanged,
  });

  final String label;
  final int? value;
  final List<Governorate> governorates;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      initialValue: governorates.any((item) => item.id == value) ? value : null,
      decoration: InputDecoration(labelText: label),
      items: [
        for (final governorate in governorates)
          DropdownMenuItem(
            value: governorate.id,
            child: Text(governorate.nameAr),
          ),
      ],
      onChanged: onChanged,
    );
  }
}

class _VehiclePicker extends StatelessWidget {
  const _VehiclePicker({
    required this.vehicles,
    required this.mode,
    required this.selected,
    required this.onChanged,
  });

  final List<Vehicle> vehicles;

  final CaptainMode mode;
  final int? selected;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final options = GoOnlinePolicy.eligible(vehicles, mode: mode);

    if (options.isEmpty && GoOnlinePolicy.eligible(vehicles).isNotEmpty) {
      return EmptyState(
        icon: Icons.block_outlined,
        title: 'مركبتك لا تعمل بـ«${StatusLabels.captainMode(mode)}»',
        message: 'الإدارة تحدّد ما تعمل به كلُّ مركبة — راجعها إن أردت هذا الوضع.',
      );
    }

    if (options.isEmpty) {
      return EmptyState(
        icon: Icons.directions_car_outlined,
        title: vehicles.isEmpty
            ? 'لا توجد مركبة مسجّلة'
            : 'لا توجد مركبة معتمدة',
        message: vehicles.isEmpty
            ? 'أضف مركبتك من شاشة المركبات ليُراجعها الفريق.'
            : 'مركباتك ما زالت قيد المراجعة.',
        action: SecondaryButton(
          label: 'المركبات',
          icon: Icons.directions_car_outlined,
          onPressed: () {
            Navigator.of(context).pop();
            context.push(Routes.vehicles);
          },
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('المركبة', style: Theme.of(context).textTheme.labelLarge),
        RadioGroup<int>(
          groupValue: selected,
          onChanged: onChanged,
          child: Column(
            children: [
              for (final vehicle in options)
                RadioListTile<int>(
                  value: vehicle.id,
                  contentPadding: EdgeInsets.zero,
                  title: Text(vehicle.displayName),
                  subtitle: Text(
                    [
                      vehicle.plateNumber,
                      if (vehicle.color != null) vehicle.color!,
                      if (vehicle.seatsCount != null)
                        '${vehicle.seatsCount} مقاعد',
                    ].join(' · '),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.all(GarajiSpacing.xl),
        child: Center(child: CircularProgressIndicator()),
      );
}
