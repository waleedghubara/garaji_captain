import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../shared/paged_notifier.dart';
import 'support_policy.dart';

sealed class SupportOutcome {
  const SupportOutcome();
}

class TicketCreated extends SupportOutcome {
  const TicketCreated(this.ticket);

  final SupportTicket ticket;
}

class ReplySent extends SupportOutcome {
  const ReplySent();
}

class SupportRejected extends SupportOutcome {
  const SupportRejected(this.messageAr, {this.field, this.closed = false});

  final String messageAr;

  final String? field;

  final bool closed;
}

final supportSettingsProvider = FutureProvider.autoDispose<SupportSettings>(
  retry: (_, _) => null,
  (ref) async {
    final settings = await ref.read(contentApiProvider).supportSettings();
    if (ref.mounted) ref.keepAlive();
    return settings;
  },
);

class SupportTicketsNotifier extends PagedNotifier<SupportTicket> {
  @override
  Future<Paginated<SupportTicket>> fetch(int page) =>
      ref.read(supportApiProvider).tickets(page: page);

  @override
  Object keyOf(SupportTicket item) => item.id;

  Future<SupportOutcome> create({
    required String? category,
    required String subject,
    required String description,
  }) async {
    final errors = SupportPolicy.validateTicket(
      category: category,
      subject: subject,
      description: description,
    );
    if (errors.isNotEmpty) {
      final first = errors.entries.first;
      return SupportRejected(first.value, field: first.key);
    }

    try {
      final ticket = await ref.read(supportApiProvider).create(
            category: category!,
            subject: subject.trim(),
            description: description.trim(),
          );
      if (ref.mounted) await refresh();
      return TicketCreated(ticket);
    } on ApiException catch (error) {
      return _reject(error);
    }
  }

  SupportRejected _reject(ApiException error) {
    if (error.isValidation) {
      final keys = error.errors?.keys;
      final field = (keys == null || keys.isEmpty) ? null : keys.first;
      return SupportRejected(
        (field == null ? null : error.fieldError(field)) ?? error.messageAr,
        field: field,
      );
    }
    return SupportRejected(ErrorView.messageFor(error));
  }
}

final supportTicketsProvider =
    AsyncNotifierProvider<SupportTicketsNotifier, PagedState<SupportTicket>>(
  SupportTicketsNotifier.new,
);

class TicketThreadNotifier extends AsyncNotifier<SupportTicket> {
  TicketThreadNotifier(this.ticketId);

  final int ticketId;

  @override
  Future<SupportTicket> build() => ref.read(supportApiProvider).ticket(ticketId);

  Future<String?> refresh() async {
    final previous = state.value;
    try {
      final next = await ref.read(supportApiProvider).ticket(ticketId);
      if (!ref.mounted) return null;
      state = AsyncValue.data(next);
      return null;
    } catch (error, stack) {
      if (!ref.mounted) return null;
      if (previous == null) state = AsyncValue.error(error, stack);
      return ErrorView.messageFor(error);
    }
  }

  Future<SupportOutcome> reply(String message) async {
    final error = SupportPolicy.validateReply(message);
    if (error != null) return SupportRejected(error, field: 'message');

    final current = state.value;
    if (current != null && !current.canReply) {
      return const SupportRejected(SupportPolicy.closedMessageAr, closed: true);
    }

    try {
      await ref.read(supportApiProvider).reply(ticketId, message.trim());
      if (ref.mounted) {
        await refresh();
        ref.invalidate(supportTicketsProvider);
      }
      return const ReplySent();
    } on ApiException catch (apiError) {
      if (apiError.hasCode(ErrorCodes.invalidTransition)) {
        if (ref.mounted) unawaitedRefresh();
        return const SupportRejected(
          SupportPolicy.closedMessageAr,
          closed: true,
        );
      }
      if (apiError.isValidation) {
        return SupportRejected(
          apiError.fieldError('message') ?? apiError.messageAr,
          field: 'message',
        );
      }
      return SupportRejected(ErrorView.messageFor(apiError));
    }
  }

  void unawaitedRefresh() {
    // ignore: discarded_futures
    refresh();
  }
}

final ticketThreadProvider =
    AsyncNotifierProvider.family<TicketThreadNotifier, SupportTicket, int>(
  TicketThreadNotifier.new,
);
