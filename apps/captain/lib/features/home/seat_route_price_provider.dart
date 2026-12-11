import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

final seatRoutePriceProvider =
    FutureProvider.autoDispose.family<SeatRoutePrice, (int, int)>(
  (ref, route) => ref
      .read(captainApiProvider)
      .seatPrice(fromGovernorateId: route.$1, toGovernorateId: route.$2),
  retry: (_, _) => null,
);
