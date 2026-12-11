import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../shared/phone_actions.dart';
import '../trip/widgets/navigate_button.dart';
import '../trip/widgets/trip_map.dart';
import 'mail_policy.dart';
import 'mail_provider.dart';
import 'widgets/mail_card.dart';
import 'widgets/release_mail_sheet.dart';
import 'widgets/verify_code_dialog.dart';

class MailDetailsScreen extends ConsumerStatefulWidget {
  const MailDetailsScreen({required this.requestId, this.tileProvider, super.key});

  final int requestId;

  final TileProvider? tileProvider;

  @override
  ConsumerState<MailDetailsScreen> createState() => _MailDetailsScreenState();
}

class _MailDetailsScreenState extends ConsumerState<MailDetailsScreen> {
  MailDetailsNotifier get _notifier =>
      ref.read(mailDetailsProvider(widget.requestId).notifier);

  void _say(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _step(MailTrackingStatus step) async {
    final outcome = await _notifier.step(step);
    switch (outcome) {
      case MailUpdated():
        break;
      case MailRejected(:final messageAr):
        _say(messageAr);
      case MailTaken():
        _say(MailPolicy.takenMessageAr);
      case MailWrongCode():
        break;
    }
  }

  Future<void> _verify() async {
    unawaited(
      showVerifyCodeDialog(context, requestId: widget.requestId).then((delivered) {
        if (delivered == true) _say('تم التسليم — أُضيفت النتيجة إلى محفظتك');
      }),
    );
  }

  Future<void> _release() async {
    unawaited(
      showReleaseMailSheet(context).then((choice) async {
        if (choice == null || !mounted) return;
        final outcome =
            await _notifier.release(reasonId: choice.reasonId, note: choice.note);
        if (!mounted) return;
        switch (outcome) {
          case MailUpdated():
            _say(MailPolicy.releasedMessageAr);
            if (context.canPop()) context.pop();
          case MailRejected(:final messageAr):
            _say(messageAr);
          case MailTaken():
          case MailWrongCode():
            break;
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = mailDetailsProvider(widget.requestId);
    final details = ref.watch(provider);
    final busy = ref.watch(provider.notifier).busy;

    return Scaffold(
      appBar: AppBar(title: Text('طلب بريد #${widget.requestId}')),
      body: details.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(provider),
        ),
        data: (request) => RefreshIndicator(
          onRefresh: () async {
            final error = await _notifier.refresh();
            if (error != null) _say(error);
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(GarajiSpacing.lg),
            children: [
              _StatusHeader(request: request),
              const SizedBox(height: GarajiSpacing.md),
              if (request.pickup.lat != 0 || request.dropoff.lat != 0)
                ClipRRect(
                  borderRadius: GarajiRadii.cardRadius,
                  child: SizedBox(
                    height: 180,
                    child: TripMap(
                      pickups: [request.pickup],
                      dropoff: request.dropoff,
                      tileProvider: widget.tileProvider,
                    ),
                  ),
                ),
              const SizedBox(height: GarajiSpacing.md),
              _AddressesCard(request: request),
              const SizedBox(height: GarajiSpacing.md),
              _PeopleCard(request: request),
              const SizedBox(height: GarajiSpacing.md),
              _PaymentCard(request: request),
              const SizedBox(height: GarajiSpacing.md),
              _Timeline(request: request),
              const SizedBox(height: GarajiSpacing.lg),
              _Actions(
                request: request,
                busy: busy,
                onStep: _step,
                onVerify: _verify,
                onRelease: _release,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusHeader extends StatelessWidget {
  const _StatusHeader({required this.request});

  final MailRequest request;

  @override
  Widget build(BuildContext context) {
    final tracking = request.trackingStatus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                request.mailType.isEmpty ? 'طرد' : request.mailType,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            StatusChip(
              label: StatusLabels.mail(request.status),
              color: StatusLabels.mailColor(request.status, context.palette),
            ),
          ],
        ),
        if (tracking != null &&
            tracking != MailTrackingStatus.unknown &&
            request.isActive) ...[
          const SizedBox(height: GarajiSpacing.xs),
          Text(
            'آخر خطوة: ${StatusLabels.mailTracking(tracking)}',
            style: GarajiText.body2.copyWith(color: context.appMuted),
          ),
        ],
        if (request.status == MailStatus.cancelled) ...[
          const SizedBox(height: GarajiSpacing.xs),
          Text(
            switch (request.cancelledBy) {
              ActorType.rider => 'ألغى المرسل الطلب',
              ActorType.admin => 'ألغت الإدارة الطلب',
              _ => 'أُلغي الطلب',
            },
            style: GarajiText.body2.copyWith(color: context.palette.error),
          ),
        ],
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.appSurface,
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(color: context.appBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: GarajiSpacing.sm),
          child,
        ],
      ),
    );
  }
}

class _AddressesCard extends StatelessWidget {
  const _AddressesCard({required this.request});

  final MailRequest request;

  @override
  Widget build(BuildContext context) {
    return _Card(
      title: 'المسار',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MailRouteLine(request: request),
          const SizedBox(height: GarajiSpacing.sm),
          _AddressRow(
            icon: Icons.trip_origin,
            color: context.palette.success,
            label: 'الاستلام',
            address: request.pickup.address,
          ),
          const SizedBox(height: GarajiSpacing.xs),
          _AddressRow(
            icon: Icons.place,
            color: context.palette.error,
            label: 'التسليم',
            address: request.dropoff.address,
          ),
          if (request.deliveryDate != null) ...[
            const SizedBox(height: GarajiSpacing.xs),
            Text(
              'موعد التسليم: ${GarajiDates.full(request.deliveryDate!)}',
              style: GarajiText.caption.copyWith(color: context.appMuted),
            ),
          ],
          if ((request.notes ?? '').isNotEmpty) ...[
            const SizedBox(height: GarajiSpacing.xs),
            Text('ملاحظات: ${request.notes}', style: GarajiText.body2),
          ],
          if (request.isActive && request.status != MailStatus.pending) ...[
            const SizedBox(height: GarajiSpacing.md),
            NavigateButton(
              target: MailPolicy.navigationTarget(request),
              label: MailPolicy.navigationLabel(request),
            ),
          ],
        ],
      ),
    );
  }
}

class _AddressRow extends StatelessWidget {
  const _AddressRow({
    required this.icon,
    required this.color,
    required this.label,
    required this.address,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String? address;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: GarajiSpacing.sm),
        Expanded(
          child: Text(
            '$label: ${(address ?? '').isEmpty ? 'بلا عنوان — بالخريطة' : address}',
            style: GarajiText.body2,
          ),
        ),
      ],
    );
  }
}

class _PeopleCard extends StatelessWidget {
  const _PeopleCard({required this.request});

  final MailRequest request;

  @override
  Widget build(BuildContext context) {
    final rider = request.rider;
    return _Card(
      title: 'الأطراف',
      child: Column(
        children: [
          _PersonRow(
            role: 'المرسل',
            name: rider?.name ?? 'يظهر بعد القبول',
            phone: rider?.phone,
          ),
          const Divider(),
          _PersonRow(
            role: 'المستلم',
            name: request.receiverName.isEmpty ? '—' : request.receiverName,
            phone: request.receiverPhone.isEmpty ? null : request.receiverPhone,
          ),
        ],
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({required this.role, required this.name, required this.phone});

  final String role;
  final String name;
  final String? phone;

  @override
  Widget build(BuildContext context) {
    final number = phone;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(role, style: GarajiText.caption.copyWith(color: context.appMuted)),
              Text(name, style: GarajiText.body1.copyWith(fontWeight: FontWeight.w700)),
              if (number != null)
                Text(
                  PhoneFormat.pretty(number),
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.right,
                  style: GarajiText.body2.copyWith(color: context.appMuted),
                ),
            ],
          ),
        ),
        if (number != null && number.isNotEmpty) ...[
          IconButton.filledTonal(
            tooltip: 'اتصال بـ$role',
            icon: const Icon(Icons.call),
            onPressed: () => PhoneActions.call(number),
          ),
          IconButton(
            tooltip: 'واتساب $role',
            icon: const Icon(Icons.chat_outlined),
            onPressed: () => PhoneActions.chat(number),
          ),
        ],
      ],
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({required this.request});

  final MailRequest request;

  @override
  Widget build(BuildContext context) {
    final earnings = request.captainEarnings;
    return _Card(
      title: 'الدفع والعمولة',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(MailPolicy.payerLabel(request), style: GarajiText.body1)),
              PriceTag(amount: request.price),
            ],
          ),
          const SizedBox(height: GarajiSpacing.xs),
          Text(
            MailPolicy.commissionExplanation(request),
            style: GarajiText.caption.copyWith(color: context.appMuted),
          ),
          if (earnings != null) ...[
            const SizedBox(height: GarajiSpacing.sm),
            Text(
              'صافيك ${Money.iqd(earnings)}',
              style: GarajiText.body1.copyWith(
                color: context.palette.success,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline({required this.request});

  final MailRequest request;

  @override
  Widget build(BuildContext context) {
    final rows = <(String, DateTime?)>[
      ('أُنشئ', request.createdAt),
      ('قُبل', request.acceptedAt),
      ('استُلم', request.pickedUpAt),
      ('سُلّم', request.deliveredAt),
    ];
    return _Card(
      title: 'التسلسل',
      child: Column(
        children: [
          for (final (label, at) in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: GarajiSpacing.xs),
              child: Row(
                children: [
                  Icon(
                    at == null ? Icons.radio_button_unchecked : Icons.check_circle,
                    size: 16,
                    color: at == null ? context.appMuted : context.palette.success,
                  ),
                  const SizedBox(width: GarajiSpacing.sm),
                  Expanded(child: Text(label, style: GarajiText.body2)),
                  Text(
                    at == null ? '—' : GarajiDates.full(at),
                    style: GarajiText.caption.copyWith(color: context.appMuted),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Actions extends ConsumerWidget {
  const _Actions({
    required this.request,
    required this.busy,
    required this.onStep,
    required this.onVerify,
    required this.onRelease,
  });

  final MailRequest request;
  final bool busy;
  final Future<void> Function(MailTrackingStatus step) onStep;
  final Future<void> Function() onVerify;
  final Future<void> Function() onRelease;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (request.status == MailStatus.delivered) {
      return _Done(
        icon: Icons.check_circle,
        color: context.palette.success,
        text: request.captainEarnings == null
            ? 'تم التسليم'
            : 'تم التسليم — صافيك ${Money.iqd(request.captainEarnings!)}',
      );
    }
    if (request.status == MailStatus.cancelled) {
      return _Done(
        icon: Icons.cancel,
        color: context.palette.error,
        text: 'انتهى هذا الطلب بالإلغاء',
      );
    }
    if (request.status == MailStatus.pending) {
      return _Done(
        icon: Icons.hourglass_empty,
        color: context.palette.info,
        text: 'الطلب بانتظار كابتن',
      );
    }

    final next = MailPolicy.nextStep(request);
    final verifyPrimary = MailPolicy.verifyIsPrimary(request);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (verifyPrimary)
          PrimaryButton(
            label: 'تم التسليم',
            icon: Icons.verified_outlined,
            loading: busy,
            onPressed: busy ? null : onVerify,
          )
        else if (next != null)
          PrimaryButton(
            label: MailPolicy.stepLabel(next),
            icon: Icons.arrow_forward,
            loading: busy,
            onPressed: busy ? null : () => onStep(next),
          ),
        if (MailPolicy.canPickUp(request)) ...[
          const SizedBox(height: GarajiSpacing.sm),
          SecondaryButton(
            label: 'تم الاستلام',
            icon: Icons.inventory_2_outlined,
            onPressed: busy ? null : () => onStep(MailTrackingStatus.pickedUp),
          ),
        ],
        if (MailPolicy.canVerify(request) && !verifyPrimary) ...[
          const SizedBox(height: GarajiSpacing.sm),
          SecondaryButton(
            label: 'تم التسليم',
            icon: Icons.verified_outlined,
            onPressed: busy ? null : onVerify,
          ),
        ],
        if (MailPolicy.canRelease(request, ref.watch(appConfigProvider).cancelRules)) ...[
          const SizedBox(height: GarajiSpacing.md),
          TextButton.icon(
            onPressed: busy ? null : onRelease,
            icon: Icon(Icons.undo, color: context.palette.error),
            label: Text(
              'إلغاء القبول',
              style: TextStyle(color: context.palette.error),
            ),
          ),
        ],
      ],
    );
  }
}

class _Done extends StatelessWidget {
  const _Done({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: GarajiRadii.cardRadius,
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: GarajiSpacing.sm),
          Expanded(
            child: Text(text, style: GarajiText.body1.copyWith(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
