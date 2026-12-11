import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../shared/paged_notifier.dart';
import 'trip_history_policy.dart';

class TripsHistoryNotifier extends PagedNotifier<CaptainTrip> {
  TripsHistoryNotifier(this.filter);

  final TripsFilter filter;

  @override
  Future<Paginated<CaptainTrip>> fetch(int page) => ref
      .read(captainApiProvider)
      .trips(status: filter.statusParam, page: page);

  @override
  Object keyOf(CaptainTrip item) => item.id;
}

final tripsHistoryProvider = AsyncNotifierProvider.family<TripsHistoryNotifier,
    PagedState<CaptainTrip>, TripsFilter>(
  TripsHistoryNotifier.new,
);

final tripDetailsProvider = FutureProvider.family<CaptainTrip, int>(
  (ref, tripId) => ref.read(captainApiProvider).tripById(tripId),
);
