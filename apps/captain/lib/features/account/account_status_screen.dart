import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import 'captain_profile_provider.dart';

class AccountStatusScreen extends ConsumerWidget {
  const AccountStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final captain = ref.watch(captainProfileProvider);
    final gate = ref.watch(captainGateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('حالة الحساب'),
        actions: [
          IconButton(
            tooltip: GarajiStrings.logout,
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authControllerProvider).logout(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () =>
            refreshCaptainProfile(ref.read(authControllerProvider)),
        child: ListView(
          padding: const EdgeInsets.all(GarajiSpacing.lg),
          children: [
            const SizedBox(height: GarajiSpacing.xl),
            _StatusCard(gate: gate, captain: captain),
            const SizedBox(height: GarajiSpacing.lg),
            if (gate == CaptainGate.pending) ...[
              const _UploadedDocuments(),
              const SizedBox(height: GarajiSpacing.lg),
              SecondaryButton(
                label: 'إدارة المركبات',
                onPressed: () async => context.push(Routes.vehicles),
              ),
            ],
            if (gate == CaptainGate.rejected) ...[
              PrimaryButton(
                label: 'تعديل المستندات',
                onPressed: () async => context.push(Routes.documents),
              ),
              const SizedBox(height: GarajiSpacing.sm),
              SecondaryButton(
                label: 'إدارة المركبات',
                onPressed: () async => context.push(Routes.vehicles),
              ),
            ],
            if (gate == CaptainGate.suspended)
              PrimaryButton(
                label: 'تواصل مع الدعم',
                onPressed: () async => context.push(Routes.support),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.gate, required this.captain});

  final CaptainGate gate;
  final Captain? captain;

  @override
  Widget build(BuildContext context) {
    final (icon, title, message) = switch (gate) {
      CaptainGate.pending => (
          Icons.hourglass_top,
          'حسابك قيد المراجعة',
          'سنراجع مستنداتك ونبلغك فور اعتمادها.',
        ),
      CaptainGate.rejected => (
          Icons.cancel_outlined,
          'تم رفض طلبك',
          captain?.rejectionReason ?? 'راجع مستنداتك وأعد رفعها.',
        ),
      CaptainGate.suspended => (
          Icons.pause_circle_outline,
          'تم إيقاف حسابك مؤقتاً',
          captain?.suspensionReason ?? 'تواصل مع الدعم لمعرفة التفاصيل.',
        ),
      _ => (
          Icons.help_outline,
          'حالة الحساب غير معروفة',
          'اسحب للتحديث.',
        ),
    };

    final color = gate == CaptainGate.pending
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.error;

    return Column(
      children: [
        Icon(icon, size: 64, color: color),
        const SizedBox(height: GarajiSpacing.lg),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: GarajiSpacing.sm),
        Text(
          message,
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _UploadedDocuments extends ConsumerWidget {
  const _UploadedDocuments();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final captain = ref.watch(captainProfileProvider);
    if (captain == null) return const SizedBox.shrink();

    final documents = <String, String?>{
      'الصورة الشخصية': captain.profileImage,
      'رخصة القيادة': captain.licenseImage,
      'الهوية (وجه)': captain.idCardFront,
      'الهوية (ظهر)': captain.idCardBack,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('المستندات المرفوعة',
            style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: GarajiSpacing.sm),
        for (final entry in documents.entries)
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              entry.value == null || entry.value!.isEmpty
                  ? Icons.radio_button_unchecked
                  : Icons.check_circle,
              color: entry.value == null || entry.value!.isEmpty
                  ? Theme.of(context).disabledColor
                  : context.palette.success,
            ),
            title: Text(entry.key),
          ),
      ],
    );
  }
}
