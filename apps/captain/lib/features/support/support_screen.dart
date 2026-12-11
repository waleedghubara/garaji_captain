import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../shared/email_actions.dart';
import '../../shared/phone_actions.dart';
import '../wallet/widgets/paged_list_view.dart';
import 'support_provider.dart';
import 'widgets/ticket_tile.dart';

class SupportScreen extends ConsumerWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tickets = ref.watch(supportTicketsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('الدعم')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(Routes.supportNewTicket),
        icon: const Icon(Icons.add_comment_outlined),
        label: const Text('تذكرة جديدة'),
      ),
      body: Column(
        children: [
          const _ContactCard(),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              GarajiSpacing.lg,
              GarajiSpacing.md,
              GarajiSpacing.lg,
              GarajiSpacing.xs,
            ),
            child: Row(
              children: [
                Text(
                  'تذاكري',
                  style: GarajiText.headline3.copyWith(color: context.appText),
                ),
              ],
            ),
          ),
          Expanded(
            child: tickets.when(
              loading: () => const SkeletonList(itemCount: 3),
              error: (error, _) => ErrorView(
                error: error,
                onRetry: () async => ref.invalidate(supportTicketsProvider),
              ),
              data: (state) => PagedListView<SupportTicket>(
                state: state,
                padding: const EdgeInsets.only(bottom: 88),
                itemBuilder: (context, ticket) => TicketTile(
                  ticket: ticket,
                  onTap: () => context.push(Routes.supportTicket(ticket.id)),
                ),
                onLoadMore: () =>
                    ref.read(supportTicketsProvider.notifier).loadMore(),
                onRefresh: () async {
                  if (ref.read(supportSettingsProvider).hasError) {
                    ref.invalidate(supportSettingsProvider);
                  }
                  final error =
                      await ref.read(supportTicketsProvider.notifier).refresh();
                  if (error != null && context.mounted) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(error)));
                  }
                },
                empty: const EmptyState(
                  title: 'لا تذاكر بعد',
                  message: 'إن واجهتك مشكلة لا تُحلّ بمكالمة، افتح تذكرةً ونتابعها معك.',
                  icon: Icons.support_agent_outlined,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends ConsumerWidget {
  const _ContactCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(supportSettingsProvider);
    return settings.when(
      loading: () => const SizedBox.shrink(),
      error: (_, _) => _ContactRetry(
        busy: settings.isLoading,
        onRetry: () => ref.invalidate(supportSettingsProvider),
      ),
      data: (value) => _contacts(context, value),
    );
  }

  Widget _contacts(BuildContext context, SupportSettings settings) {
    final phone = settings.supportPhone;
    final whatsapp = settings.supportWhatsapp;
    final email = settings.supportEmail;
    if ((phone ?? '').isEmpty && (whatsapp ?? '').isEmpty && (email ?? '').isEmpty) {
      return const SizedBox.shrink();
    }

    Future<void> report(bool ok, String what) async {
      if (ok || !context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('تعذّر فتح $what')));
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(
        GarajiSpacing.lg,
        GarajiSpacing.lg,
        GarajiSpacing.lg,
        0,
      ),
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      decoration: BoxDecoration(
        color: context.appSurface,
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(color: context.appBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('تواصل مباشر', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: GarajiSpacing.sm),
          Wrap(
            spacing: GarajiSpacing.sm,
            runSpacing: GarajiSpacing.sm,
            children: [
              if ((phone ?? '').isNotEmpty)
                ActionChip(
                  avatar: const Icon(Icons.call, size: 18),
                  label: const Text('اتصال'),
                  onPressed: () async =>
                      report(await PhoneActions.call(phone!), 'الهاتف'),
                ),
              if ((whatsapp ?? '').isNotEmpty)
                ActionChip(
                  avatar: const Icon(Icons.chat, size: 18),
                  label: const Text('واتساب'),
                  onPressed: () async =>
                      report(await PhoneActions.chat(whatsapp!), 'واتساب'),
                ),
              if ((email ?? '').isNotEmpty)
                ActionChip(
                  avatar: const Icon(Icons.mail_outline, size: 18),
                  label: const Text('بريد'),
                  onPressed: () async => report(
                    await EmailActions.compose(email!, subject: 'دعم كابتن گراجي'),
                    'البريد',
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactRetry extends StatelessWidget {
  const _ContactRetry({required this.onRetry, this.busy = false});

  final VoidCallback onRetry;

  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        GarajiSpacing.lg,
        GarajiSpacing.lg,
        GarajiSpacing.lg,
        0,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'تعذّر تحميل وسائل التواصل',
              style: GarajiText.body2.copyWith(color: context.appMuted),
            ),
          ),
          if (busy)
            const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            TextButton(onPressed: onRetry, child: const Text('إعادة المحاولة')),
        ],
      ),
    );
  }
}
