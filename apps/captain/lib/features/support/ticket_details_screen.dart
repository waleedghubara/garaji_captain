import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'support_policy.dart';
import 'support_provider.dart';

class TicketDetailsScreen extends ConsumerStatefulWidget {
  const TicketDetailsScreen({required this.ticketId, super.key});

  final int ticketId;

  @override
  ConsumerState<TicketDetailsScreen> createState() =>
      _TicketDetailsScreenState();
}

class _TicketDetailsScreenState extends ConsumerState<TicketDetailsScreen> {
  final _message = TextEditingController();
  String? _error;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _message.addListener(() {
      if (_error != null) setState(() => _error = null);
    });
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = ticketThreadProvider(widget.ticketId);
    final ticket = ref.watch(provider);

    return Scaffold(
      appBar: AppBar(
        title: Text(ticket.value?.subject ?? 'التذكرة'),
        actions: [
          if (ticket.value != null)
            Padding(
              padding: const EdgeInsets.only(left: GarajiSpacing.md),
              child: Center(
                child: StatusChip(
                  label: StatusLabels.ticket(ticket.value!.status),
                  color: SupportPolicy.statusColor(ticket.value!.status, context.palette),
                ),
              ),
            ),
        ],
      ),
      body: ticket.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(provider),
        ),
        data: (value) => Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  final error = await ref.read(provider.notifier).refresh();
                  if (error != null && context.mounted) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(error)));
                  }
                },
                child: _Thread(ticket: value),
              ),
            ),
            if (value.canReply)
              _Composer(
                controller: _message,
                sending: _sending,
                errorText: _error,
                onSend: _send,
              )
            else
              const _ClosedNotice(),
          ],
        ),
      ),
    );
  }

  Future<void> _send() async {
    if (_sending) return;
    setState(() => _sending = true);

    final outcome = await ref
        .read(ticketThreadProvider(widget.ticketId).notifier)
        .reply(_message.text);
    if (!mounted) return;
    setState(() => _sending = false);

    switch (outcome) {
      case ReplySent():
        _message.clear();
      case SupportRejected(:final field, :final messageAr) when field == 'message':
        setState(() => _error = messageAr);
      case SupportRejected(:final messageAr):
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(messageAr)));
      case TicketCreated():
        break;
    }
  }
}

class _Thread extends StatelessWidget {
  const _Thread({required this.ticket});

  final SupportTicket ticket;

  @override
  Widget build(BuildContext context) {
    final entries = SupportPolicy.thread(ticket);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      children: [
        Text(
          '${SupportPolicy.categoryLabel(ticket.category)}'
          '${SupportPolicy.hasRealDate(ticket.createdAt) ? ' · ${GarajiDates.full(ticket.createdAt)}' : ''}',
          style: GarajiText.caption.copyWith(color: context.appMuted),
        ),
        const SizedBox(height: GarajiSpacing.md),
        for (final entry in entries) _Bubble(entry: entry),
        if (entries.isEmpty)
          const EmptyState(
            title: 'لا ردود بعد',
            message: 'سنردّ عليك هنا.',
            icon: Icons.forum_outlined,
          ),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.entry});

  final ThreadEntry entry;

  @override
  Widget build(BuildContext context) {
    final mine = entry.fromMe;
    final color = mine
        ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.14)
        : context.appSurfaceAlt;

    return Align(
      alignment: mine ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: GarajiSpacing.sm),
        padding: const EdgeInsets.all(GarajiSpacing.md),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.82,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: GarajiRadii.cardRadius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entry.isOpening ? 'وصف المشكلة' : (mine ? 'أنت' : 'فريق الدعم'),
              style: GarajiText.caption.copyWith(
                color: context.appMuted,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: GarajiSpacing.xs),
            SelectableText(entry.text, style: GarajiText.body1),
            if (SupportPolicy.hasRealDate(entry.at)) ...[
              const SizedBox(height: GarajiSpacing.xs),
              Text(
                GarajiDates.full(entry.at),
                style: GarajiText.caption.copyWith(color: context.appMuted),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.sending,
    required this.errorText,
    required this.onSend,
  });

  final TextEditingController controller;
  final bool sending;
  final String? errorText;
  final Future<void> Function() onSend;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          GarajiSpacing.lg,
          GarajiSpacing.sm,
          GarajiSpacing.lg,
          GarajiSpacing.sm,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                maxLength: SupportPolicy.maxReply,
                maxLines: 4,
                minLines: 1,
                decoration: InputDecoration(
                  hintText: 'اكتب ردّك…',
                  errorText: errorText,
                  counterText: '',
                ),
              ),
            ),
            const SizedBox(width: GarajiSpacing.sm),
            IconButton.filled(
              tooltip: 'إرسال',
              onPressed: sending ? null : onSend,
              icon: sending
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClosedNotice extends StatelessWidget {
  const _ClosedNotice();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(GarajiSpacing.md),
        color: context.appSurfaceAlt,
        child: Text(
          SupportPolicy.closedMessageAr,
          textAlign: TextAlign.center,
          style: GarajiText.body2.copyWith(color: context.appMuted),
        ),
      ),
    );
  }
}
