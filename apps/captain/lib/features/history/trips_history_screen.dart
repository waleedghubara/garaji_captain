import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../wallet/widgets/paged_list_view.dart';
import 'trip_history_policy.dart';
import 'trips_history_provider.dart';
import 'widgets/trip_history_tile.dart';

class TripsHistoryScreen extends StatelessWidget {
  const TripsHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: TripsFilter.values.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('سجل الرحلات'),
          bottom: TabBar(
            tabs: [
              for (final filter in TripsFilter.values)
                Tab(text: filter.labelAr),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            for (final filter in TripsFilter.values) _TripsTab(filter: filter),
          ],
        ),
      ),
    );
  }
}

class _TripsTab extends ConsumerWidget {
  const _TripsTab({required this.filter});

  final TripsFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = tripsHistoryProvider(filter);
    final trips = ref.watch(provider);

    return trips.when(
      loading: () => const SkeletonList(),
      error: (error, _) => ErrorView(
        error: error,
        onRetry: () async => ref.invalidate(provider),
      ),
      data: (state) => PagedListView<CaptainTrip>(
        state: state,
        itemBuilder: (context, trip) => TripHistoryTile(
          trip: trip,
          onTap: () => context.push(Routes.tripDetails(trip.id)),
        ),
        onLoadMore: () => ref.read(provider.notifier).loadMore(),
        onRefresh: () async {
          final error = await ref.read(provider.notifier).refresh();
          if (error != null && context.mounted) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(error)));
          }
        },
        empty: EmptyState(
          title: switch (filter) {
            TripsFilter.all => 'لا رحلات بعد',
            TripsFilter.completed => 'لا رحلات مكتملة',
            TripsFilter.cancelled => 'لا رحلات ملغاة',
          },
          message: 'كل رحلة تقبلها تظهر هنا بتفاصيلها وأرباحها.',
          icon: Icons.history,
        ),
      ),
    );
  }
}
