import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../app/session_actions.dart';

class DeleteAccountScreen extends ConsumerStatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  ConsumerState<DeleteAccountScreen> createState() =>
      _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends ConsumerState<DeleteAccountScreen> {
  bool _understood = false;
  bool _deleting = false;

  String? _refusal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حذف الحساب')),
      body: ListView(
        padding: const EdgeInsets.all(GarajiSpacing.lg),
        children: [
          const _Section(
            title: 'ماذا يحدث عند الحذف',
            items: [
              'يُغلق حسابك ولن تستطيع الدخول به من أيّ جهاز.',
              'تُحفظ سجلات رحلاتك ومحفظتك للتسوية والمراجعة، ولا تُعرض باسمك.',
              'رصيد محفظتك لا يُحوَّل تلقائياً — اسحبه قبل الحذف.',
              'لا يمكن التراجع عن الحذف.',
            ],
          ),
          const SizedBox(height: GarajiSpacing.lg),
          const _Section(
            title: 'قبل أن تحذف',
            items: [
              'لا رحلة نشطة أو مفتوحة للحجز.',
              'لا طلب بريد قائم.',
              'لا طلب سحب قيد المعالجة.',
            ],
          ),
          if (_refusal != null) ...[
            const SizedBox(height: GarajiSpacing.lg),
            _Refusal(message: _refusal!),
          ],
          const SizedBox(height: GarajiSpacing.lg),
          CheckboxListTile(
            value: _understood,
            onChanged: (value) => setState(() => _understood = value ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            title: const Text('أفهم أنّ الحذف نهائيّ ولا يُتراجَع عنه'),
          ),
          const SizedBox(height: GarajiSpacing.md),
          PrimaryButton(
            label: 'حذف الحساب',
            icon: Icons.delete_forever_outlined,
            danger: true,
            loading: _deleting,
            onPressed: _understood ? _confirmAndDelete : null,
          ),
        ],
      ),
    );
  }

  Future<void> _confirmAndDelete() async {
    unawaited(
      _askFinalConfirmation().then((confirmed) {
        if (confirmed && mounted) unawaited(_delete());
      }),
    );
  }

  Future<bool> _askFinalConfirmation() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(Icons.warning_amber_rounded, color: context.palette.error),
        title: const Text('حذف الحساب نهائياً؟'),
        content: const Text('سيُسجَّل خروجك الآن ولن تستطيع الدخول ثانيةً.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('تراجع'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: context.palette.error),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('احذف حسابي'),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _delete() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() {
      _deleting = true;
      _refusal = null;
    });

    final outcome = await ref.read(sessionActionsProvider).deleteAccount();

    switch (outcome) {
      case DeleteSucceeded():
        if (mounted) setState(() => _deleting = false);
      case DeleteRefused(:final messageAr, :final blocked):
        if (!mounted) return;
        setState(() {
          _deleting = false;
          _refusal = blocked ? messageAr : null;
        });
        if (!blocked) {
          messenger.showSnackBar(SnackBar(content: Text(messageAr)));
        }
    }
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.items});

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GarajiText.headline3.copyWith(color: context.appText)),
        const SizedBox(height: GarajiSpacing.sm),
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: GarajiSpacing.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('• '),
                Expanded(child: Text(item, style: GarajiText.body1)),
              ],
            ),
          ),
      ],
    );
  }
}

class _Refusal extends StatelessWidget {
  const _Refusal({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.palette.error.withValues(alpha: 0.10),
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(color: context.palette.error),
      ),
      child: Row(
        children: [
          Icon(Icons.block, color: context.palette.error),
          const SizedBox(width: GarajiSpacing.sm),
          Expanded(
            child: Text(
              'لا يمكن الحذف الآن: $message',
              style: GarajiText.body2.copyWith(
                color: context.palette.error,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
