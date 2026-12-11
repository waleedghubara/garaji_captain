import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../app/widgets/heartbeat_banner.dart';
import '../../app/widgets/presence_lost_card.dart';
import '../presence/battery_hint.dart';
import 'captain_status_provider.dart';
import 'widgets/active_trip_banner.dart';
import 'widgets/mode_switch.dart';
import 'widgets/pending_offer_banner.dart';
import 'widgets/wallet_chip.dart';

final activeTripLandingProvider = Provider<ActiveTripLanding>(
  (ref) => ActiveTripLanding(),
);

class ActiveTripLanding {
  bool done = false;
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _map = MapController();

  @override
  void dispose() {
    _map.dispose();
    super.dispose();
  }

  void _landOnActiveTrip(CaptainStatus status) {
    final landing = ref.read(activeTripLandingProvider);
    if (landing.done) return;
    landing.done = true;

    final tripId = status.currentTripId;
    if (tripId == null) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.go(Routes.trip(tripId));
    });
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider);
    final status = ref.watch(captainStatusProvider);
    final point = status.value;

    if (point != null) _landOnActiveTrip(point);

    final position = (point?.lat != null && point?.lng != null)
        ? LatLng(point!.lat!, point.lng!)
        : null;

    return BatteryHintHost(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: GarajiMap(
                config: config.map,
                controller: _map,
                initialCenter: position ?? IraqBounds.center,
                markers: [
                  if (position != null)
                    Marker(
                      point: position,
                      width: 48,
                      height: 48,
                      child: CaptainCarMarker(headingDeg: point?.heading ?? 0),
                    ),
                ],
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(GarajiSpacing.md),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const WalletChip(),
                            _LocateButton(
                              onPressed: position == null
                                  ? null
                                  : () => _map.move(position, 15),
                            ),
                          ],
                        ),
                        const SizedBox(height: GarajiSpacing.sm),
                        const PresenceLostCard(),
                        const HeartbeatBanner(),
                        const ActiveTripBanner(),
                        const PendingOfferBanner(),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: GarajiRadii.sheetRadius,
                      boxShadow: const [
                        BoxShadow(blurRadius: 16, color: Color(0x1A000000)),
                      ],
                    ),
                    padding: const EdgeInsets.fromLTRB(
                      GarajiSpacing.lg,
                      GarajiSpacing.sm,
                      GarajiSpacing.lg,
                      GarajiSpacing.lg,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 40,
                          height: 4,
                          margin: const EdgeInsets.only(bottom: GarajiSpacing.md),
                          decoration: BoxDecoration(
                            color: context.appBorder,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const ModeSwitch(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocateButton extends StatelessWidget {
  const _LocateButton({required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surface,
      shape: const CircleBorder(),
      elevation: 3,
      shadowColor: Colors.black26,
      child: IconButton(
        tooltip: 'موقعي',
        onPressed: onPressed,
        iconSize: 26,
        padding: const EdgeInsets.all(GarajiSpacing.md),
        color: colors.onSurface,
        icon: const Icon(Icons.my_location_rounded),
      ),
    );
  }
}
