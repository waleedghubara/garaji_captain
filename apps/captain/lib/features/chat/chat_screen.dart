import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'chat_provider.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({
    required this.rideId,
    this.riderName,
    this.rideStatus,
    super.key,
  });

  final int rideId;
  final String? riderName;

  final RideStatus? rideStatus;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  bool _sending = false;

  ChatNotifier? _notifier;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(chatProvider(widget.rideId).notifier);
      _notifier = notifier;
      notifier.startPolling();
      unawaited(notifier.markSeen());

      final status = widget.rideStatus;
      if (status != null) notifier.closeFor(status);
    });
  }

  @override
  void dispose() {
    _notifier?.stopPolling();
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = chatProvider(widget.rideId);
    final thread = ref.watch(provider);

    ref.listen(provider, (previous, next) {
      final value = next.value;
      if (value == null) return;
      if (value.lastId > (previous?.value?.lastId ?? 0)) {
        unawaited(ref.read(provider.notifier).markSeen());
        _scrollToEnd();
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(widget.riderName ?? 'المحادثة')),
      body: thread.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(provider),
        ),
        data: (value) => Column(
          children: [
            Expanded(child: _Messages(thread: value, controller: _scroll,
                onRetry: _retry,)),
            if (value.closed)
              const _ClosedNotice()
            else ...[
              _Templates(onPick: (key) => _send(templateKey: key)),
              _Composer(
                controller: _input,
                sending: _sending,
                onSend: () => _send(text: _input.text.trim()),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _send({String? text, String? templateKey}) async {
    if (text != null && text.isEmpty) return;
    if (_sending) return;

    setState(() => _sending = true);
    if (text != null) _input.clear();

    final error = await ref
        .read(chatProvider(widget.rideId).notifier)
        .send(text: text, templateKey: templateKey);

    if (!mounted) return;
    setState(() => _sending = false);
    _scrollToEnd();

    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
    }
  }

  Future<void> _retry(PendingMessage message) async {
    final error =
        await ref.read(chatProvider(widget.rideId).notifier).retry(message);
    if (mounted && error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
    }
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.jumpTo(_scroll.position.maxScrollExtent);
      }
    });
  }
}

class _Messages extends StatelessWidget {
  const _Messages({
    required this.thread,
    required this.controller,
    required this.onRetry,
  });

  final ChatThread thread;
  final ScrollController controller;
  final Future<void> Function(PendingMessage) onRetry;

  @override
  Widget build(BuildContext context) {
    if (thread.messages.isEmpty && thread.pending.isEmpty) {
      return const EmptyState(
        title: 'لا رسائل بعد',
        message: 'اكتب أو اختر ردّاً سريعاً.',
        icon: Icons.chat_bubble_outline,
      );
    }

    return ListView(
      controller: controller,
      padding: const EdgeInsets.all(GarajiSpacing.md),
      children: [
        for (final message in thread.messages)
          _Bubble(
            text: message.text ?? '',
            mine: message.isFromCaptain,
            at: message.createdAt,
            seen: message.isFromCaptain && message.readAt != null,
          ),
        for (final message in thread.pending)
          _Bubble(
            text: message.text ?? '',
            mine: true,
            at: message.at,
            failed: message.failed,
            onRetry: message.failed ? () => onRetry(message) : null,
          ),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({
    required this.text,
    required this.mine,
    required this.at,
    this.seen = false,
    this.failed = false,
    this.onRetry,
  });

  final String text;
  final bool mine;
  final DateTime at;
  final bool seen;
  final bool failed;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final color = failed
        ? context.palette.error.withValues(alpha: 0.12)
        : mine
            ? context.palette.accentSoft
            : Theme.of(context).colorScheme.surfaceContainerHighest;

    return Align(
      alignment: mine ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: GarajiSpacing.sm),
        padding: const EdgeInsets.all(GarajiSpacing.md),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.75,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: GarajiRadii.cardRadius,
          border: failed ? Border.all(color: context.palette.error) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(text),
            const SizedBox(height: GarajiSpacing.xs),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  GarajiDates.time(at),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (seen) ...[
                  const SizedBox(width: GarajiSpacing.xs),
                  Icon(Icons.done_all, size: 14,
                      color: context.palette.info,),
                ],
                if (failed) ...[
                  const SizedBox(width: GarajiSpacing.sm),
                  InkWell(
                    onTap: onRetry,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.refresh, size: 14,
                            color: context.palette.error,),
                        SizedBox(width: 2),
                        Text(
                          'لم تُرسل — أعد المحاولة',
                          style: TextStyle(
                            fontSize: 11,
                            color: context.palette.error,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Templates extends ConsumerWidget {
  const _Templates({required this.onPick});

  final void Function(String key) onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final replies = ref.watch(appConfigProvider).quickReplies.captain;
    if (replies.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: GarajiSpacing.md),
        itemCount: replies.length,
        separatorBuilder: (_, _) => const SizedBox(width: GarajiSpacing.sm),
        itemBuilder: (context, index) => Center(
          child: ActionChip(
            label: Text(replies[index].textAr),
            onPressed: () => onPick(replies[index].key),
          ),
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.sending,
    required this.onSend,
  });

  final TextEditingController controller;
  final bool sending;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(GarajiSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                maxLength: 500,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSend(),
                decoration: const InputDecoration(
                  hintText: 'اكتب رسالة…',
                  counterText: '',
                ),
              ),
            ),
            const SizedBox(width: GarajiSpacing.sm),
            IconButton.filled(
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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Text(
        ChatPolicy.closedMessageAr,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}
