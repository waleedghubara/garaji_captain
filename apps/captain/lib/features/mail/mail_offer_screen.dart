import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import 'mail_offer_inbox.dart';
import 'mail_policy.dart';

class MailOfferRouteScreen extends ConsumerStatefulWidget {
  const MailOfferRouteScreen({required this.requestId, super.key});

  final int requestId;

  @override
  ConsumerState<MailOfferRouteScreen> createState() => _MailOfferRouteScreenState();
}

class _MailOfferRouteScreenState extends ConsumerState<MailOfferRouteScreen> {
  bool _loading = true;
  bool _accepting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(mailOfferProvider.notifier).announce(widget.requestId);
      if (mounted) setState(() => _loading = false);
    });
  }

  Future<void> _accept(MailRequest request) async {
    setState(() => _accepting = true);
    final outcome = await ref.read(mailOfferProvider.notifier).accept(request.id);
    if (!mounted) return;
    setState(() => _accepting = false);

    final messenger = ScaffoldMessenger.of(context);
    switch (outcome) {
      case MailUpdated(:final request):
        messenger.showSnackBar(const SnackBar(content: Text('تم قبول الطلب')));
        context.go(Routes.mailDetails(request.id));
      case MailTaken():
        messenger.showSnackBar(const SnackBar(content: Text(MailPolicy.takenMessageAr)));
        _next();
      case MailRejected(:final messageAr):
        messenger.showSnackBar(SnackBar(content: Text(messageAr)));
      case MailWrongCode():
        break;
    }
  }

  void _ignore(MailRequest request) {
    ref.read(mailOfferProvider.notifier).ignore(request.id);
    _next();
  }

  void _next() {
    final next = ref.read(mailOfferProvider).current;
    if (next != null && next.id != widget.requestId) {
      context.pushReplacement(Routes.mailOffer(next.id));
    } else {
      context.go(Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final request = ref.watch(mailOfferProvider).find(widget.requestId);

    if (request == null) {
      return Scaffold(
        body: Center(
          child: _loading
              ? const CircularProgressIndicator()
              : EmptyState(
                  title: 'لم يعد الطلب متاحاً',
                  message: 'قبله كابتنٌ آخر أو أُلغي.',
                  icon: Icons.local_post_office_outlined,
                  action: PrimaryButton(
                    label: 'الرئيسية',
                    expanded: false,
                    onPressed: () async => context.go(Routes.home),
                  ),
                ),
        ),
      );
    }

    return MailOfferScreen(
      request: request,
      accepting: _accepting,
      onAccept: () => _accept(request),
      onIgnore: () async => _ignore(request),
    );
  }
}

class MailOfferScreen extends StatelessWidget {
  const MailOfferScreen({
    required this.request,
    required this.onAccept,
    required this.onIgnore,
    this.accepting = false,
    super.key,
  });

  final MailRequest request;
  final Future<void> Function() onAccept;
  final Future<void> Function() onIgnore;

  final bool accepting;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notes = request.notes?.trim() ?? '';

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !accepting) unawaited(onIgnore());
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(GarajiSpacing.md),
                child: Icon(
                  Icons.local_post_office_outlined,
                  size: 56,
                  color: theme.colorScheme.primary,
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(GarajiSpacing.lg),
                  children: [
                    Text('طلب بريد جديد', style: theme.textTheme.titleLarge),
                    const SizedBox(height: GarajiSpacing.md),
                    _Row(
                      icon: Icons.route_outlined,
                      label: 'المسار',
                      value: MailPolicy.routeLabel(request),
                    ),
                    if ((request.pickup.address ?? '').isNotEmpty)
                      _Row(
                        icon: Icons.trip_origin,
                        label: 'الاستلام',
                        value: request.pickup.address!,
                      ),
                    if ((request.dropoff.address ?? '').isNotEmpty)
                      _Row(
                        icon: Icons.place_outlined,
                        label: 'التسليم',
                        value: request.dropoff.address!,
                      ),
                    _Row(
                      icon: Icons.inventory_2_outlined,
                      label: 'نوع البريد',
                      value: request.mailType.isEmpty ? 'طرد' : request.mailType,
                    ),
                    if (request.deliveryDate != null)
                      _Row(
                        icon: Icons.event_outlined,
                        label: 'موعد التسليم',
                        value: GarajiDates.full(request.deliveryDate!),
                      ),
                    _Row(
                      icon: Icons.payments_outlined,
                      label: 'الدفع',
                      value: MailPolicy.payerLabel(request),
                    ),
                    if (notes.isNotEmpty)
                      _Row(icon: Icons.notes_outlined, label: 'ملاحظات', value: notes),
                    const Divider(height: GarajiSpacing.xl),
                    _Earnings(request: request),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(GarajiSpacing.lg),
                child: Row(
                  spacing: GarajiSpacing.sm,
                  children: [
                    Expanded(
                      child: SecondaryButton(
                        label: 'تجاهل',
                        onPressed: accepting ? null : onIgnore,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: PrimaryButton(
                        label: 'قبول',
                        loading: accepting,
                        onPressed: accepting ? null : onAccept,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Earnings extends StatelessWidget {
  const _Earnings({required this.request});

  final MailRequest request;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final commission = request.commissionAmount;
    final earnings = request.captainEarnings;
    return Column(
      children: [
        _MoneyRow(label: 'أجرة التوصيل', amount: request.price),
        if (commission != null) _MoneyRow(label: 'العمولة', amount: -commission),
        const SizedBox(height: GarajiSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              earnings == null ? 'الأجرة' : 'صافي أرباحك',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              Money.iqd(earnings ?? request.price),
              style: theme.textTheme.titleLarge?.copyWith(
                color: context.palette.success,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MoneyRow extends StatelessWidget {
  const _MoneyRow({required this.label, required this.amount});

  final String label;
  final int amount;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: GarajiSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(Money.iqd(amount), style: style),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label, style: theme.textTheme.labelMedium),
      subtitle: Text(value, style: theme.textTheme.bodyLarge),
    );
  }
}
