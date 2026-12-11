import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

class TripMap extends ConsumerWidget {
  const TripMap({
    required this.pickups,
    required this.dropoff,
    this.numbered = false,
    this.captain,
    this.route,
    this.tileProvider,
    super.key,
  });

  final List<RidePoint> pickups;

  final RidePoint? dropoff;

  final bool numbered;

  final GeoPoint? captain;

  final String? route;

  final TileProvider? tileProvider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider).map;
    final line = PolylineCodec.decode(route);
    final here = captain;
    final first = pickups.isEmpty ? dropoff : pickups.first;
    final center = here != null
        ? LatLng(here.lat, here.lng)
        : first != null
            ? LatLng(first.lat, first.lng)
            : null;
    if (center == null) return ColoredBox(color: context.appSurfaceAlt);
    final drop = dropoff;

    return GarajiMap(
      config: config,
      interactive: false,
      tileProvider: tileProvider,
      initialCenter: center,
      polylines: [
        if (line.length >= 2)
          Polyline(
            points: line,
            strokeWidth: 4,
            color: context.palette.statusActive,
          ),
      ],
      markers: [
        for (var index = 0; index < pickups.length; index++)
          if (numbered)
            Marker(
              point: LatLng(pickups[index].lat, pickups[index].lng),
              width: 32,
              height: 32,
              child: _NumberedPin(order: index + 1),
            )
          else
            PinMarker.pickup(
              LatLng(pickups[index].lat, pickups[index].lng),
            ),
        if (drop != null) PinMarker.dropoff(LatLng(drop.lat, drop.lng)),
        if (here != null) CaptainCarMarker.at(LatLng(here.lat, here.lng)),
      ],
    );
  }
}

class _NumberedPin extends StatelessWidget {
  const _NumberedPin({required this.order});

  final int order;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.palette.statusActive,
        shape: BoxShape.circle,
        border: Border.all(color: context.palette.onStatus, width: 2),
        boxShadow: const [
          BoxShadow(color: Colors.black38, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        '$order',
        style: TextStyle(
          color: context.palette.onStatus,
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    );
  }
}
