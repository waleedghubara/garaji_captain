import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import 'offer_inbox.dart';
import 'offer_inbox_provider.dart';
import 'offer_screen.dart';

class OfferRouteScreen extends ConsumerStatefulWidget {
  const OfferRouteScreen({required this.offerId, super.key});

  final int offerId;

  @override
  ConsumerState<OfferRouteScreen> createState() => _OfferRouteScreenState();
}

class _OfferRouteScreenState extends ConsumerState<OfferRouteScreen> {
  bool _accepting = false;

  OfferInboxNotifier? _notifier;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(offerInboxProvider.notifier);
      _notifier = notifier;
      notifier
        ..startPolling()
        ..refresh();
    });
  }

  @override
  void dispose() {
    _notifier?.stopPolling();
    super.dispose();
  }

  Offer? _find(OfferInboxState inbox) {
    if (inbox.current?.offerId == widget.offerId) return inbox.current;
    for (final offer in inbox.queue) {
      if (offer.offerId == widget.offerId) return offer;
    }
    return inbox.current;
  }

  Future<void> _accept(Offer offer) async {
    setState(() => _accepting = true);
    final outcome =
        await ref.read(offerInboxProvider.notifier).accept(offer.offerId);
    if (!mounted) return;
    setState(() => _accepting = false);

    switch (outcome) {
      case OfferAccepted(:final tripId):
        context.go(Routes.trip(tripId));
      case OfferGone(:final reason):
        _leaveWith(reason.messageAr);
      case AcceptRejected(:final messageAr):
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(messageAr)));
    }
  }

  Future<void> _reject(Offer offer) async {
    await ref.read(offerInboxProvider.notifier).reject(offer.offerId);
    if (mounted) _next();
  }

  void _leaveWith(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    _next();
  }

  void _next() {
    final next = ref.read(offerInboxProvider).current;
    if (next != null && next.offerId != widget.offerId) {
      context.pushReplacement(Routes.offer(next.offerId));
    } else {
      context.go(Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final inbox = ref.watch(offerInboxProvider);
    final offer = _find(inbox);

    if (offer == null) {
      return Scaffold(
        body: Center(
          child: EmptyState(
            title: 'انتهى العرض',
            icon: Icons.timer_off_outlined,
            action: PrimaryButton(
              label: 'الرئيسية',
              expanded: false,
              onPressed: () async => context.go(Routes.home),
            ),
          ),
        ),
      );
    }

    return OfferScreen(
      offer: offer,
      accepting: _accepting,
      onAccept: () => _accept(offer),
      onReject: () => _reject(offer),
      onTimeout: () {
        ref.read(offerInboxProvider.notifier).timeout(offer.offerId);
        _leaveWith(OfferCloseReason.timeout.messageAr);
      },
    );
  }
}
