import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import 'schedule_policy.dart';
import 'schedule_provider.dart';
import 'widgets/schedule_card.dart';

class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen>
    with WidgetsBindingObserver {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _ticker = Timer.periodic(
      const Duration(seconds: 30),
      (_) => mounted ? setState(() {}) : null,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    super.dispose();
  }

  @override
  // ignore: avoid_renaming_method_parameters
  void didChangeAppLifecycleState(AppLifecycleState lifecycle) {
    if (lifecycle == AppLifecycleState.resumed) {
      unawaited(ref.read(scheduleProvider.notifier).refresh());
    }
  }

  @override
  Widget build(BuildContext context) {
    final schedule = ref.watch(scheduleProvider);
    final now = ref.read(serverClockProvider).now();

    return Scaffold(
      appBar: AppBar(
        title: const Text('المواعيد'),
        actions: [
          IconButton(
            tooltip: 'سجل الرحلات',
            icon: const Icon(Icons.history),
            onPressed: () => context.push(Routes.trips),
          ),
        ],
      ),
      body: schedule.when(
        loading: () => const SkeletonList(itemHeight: 150),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(scheduleProvider),
        ),
        data: (rides) {
          final groups = SchedulePolicy.group(rides, now: now);
          return RefreshIndicator(
            onRefresh: () => _refresh(context),
            child: groups.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.6,
                        child: const EmptyState(
                          title: 'لا توجد رحلات مجدولة',
                          message:
                              'الرحلات المجدولة التي تقبلها تظهر هنا بموعدها.',
                          icon: Icons.event_available_outlined,
                        ),
                      ),
                    ],
                  )
                : ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(GarajiSpacing.lg),
                    children: [
                      for (final group in groups) ...[
                        _DayHeader(label: group.label),
                        for (final ride in group.rides)
                          ScheduleCard(
                            ride: ride,
                            now: now,
                            onOpen: _openerFor(ride),
                          ),
                      ],
                    ],
                  ),
          );
        },
      ),
    );
  }

  VoidCallback? _openerFor(Ride ride) {
    final tripId = SchedulePolicy.tripIdFor(ride);
    if (tripId == null) return null;
    return () => context.go(Routes.trip(tripId));
  }

  Future<void> _refresh(BuildContext context) async {
    final error = await ref.read(scheduleProvider.notifier).refresh();
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    }
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: GarajiSpacing.sm,
        bottom: GarajiSpacing.md,
      ),
      child: Text(
        label,
        style: GarajiText.headline3.copyWith(color: context.appText),
      ),
    );
  }
}
