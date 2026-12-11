import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import 'wallet_policy.dart';
import 'wallet_provider.dart';

class NewWithdrawalScreen extends ConsumerStatefulWidget {
  const NewWithdrawalScreen({super.key});

  @override
  ConsumerState<NewWithdrawalScreen> createState() =>
      _NewWithdrawalScreenState();
}

class _NewWithdrawalScreenState extends ConsumerState<NewWithdrawalScreen> {
  final _amount = TextEditingController();
  final _bankName = TextEditingController();
  final _accountNumber = TextEditingController();
  final _accountHolder = TextEditingController();
  final _errors = <String, String>{};

  @override
  void initState() {
    super.initState();
    _amount.addListener(() => setState(() => _errors.remove('amount')));
    _bankName.addListener(() => setState(() => _errors.remove('bank_name')));
    _accountNumber
        .addListener(() => setState(() => _errors.remove('account_number')));
    _accountHolder
        .addListener(() => setState(() => _errors.remove('account_holder')));
  }

  @override
  void dispose() {
    _amount.dispose();
    _bankName.dispose();
    _accountNumber.dispose();
    _accountHolder.dispose();
    super.dispose();
  }

  bool get _filled =>
      WalletPolicy.parseAmount(_amount.text) != null &&
      _bankName.text.trim().isNotEmpty &&
      _accountNumber.text.trim().isNotEmpty &&
      _accountHolder.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final wallet = ref.watch(walletProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('طلب سحب')),
      body: wallet.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(walletProvider),
        ),
        data: (summary) {
          final minimum = summary.minWithdrawalAmount?.round() ??
              ref.read(appConfigProvider).minWithdrawalAmount;
          final available = WalletPolicy.maxWithdrawable(summary);
          final canWithdraw =
              WalletPolicy.canWithdraw(summary, minimum: minimum);

          return ListView(
            padding: const EdgeInsets.all(GarajiSpacing.lg),
            children: [
              _Limits(available: available, minimum: minimum),
              if (!canWithdraw) ...[
                const SizedBox(height: GarajiSpacing.md),
                const _Notice('رصيدك أقل من الحد الأدنى للسحب'),
              ],
              const SizedBox(height: GarajiSpacing.lg),
              TextField(
                controller: _amount,
                enabled: canWithdraw,
                keyboardType: TextInputType.number,
                textDirection: TextDirection.ltr,
                inputFormatters: [_digitsOnly],
                decoration: InputDecoration(
                  labelText: 'المبلغ (د.ع)',
                  helperText: WalletPolicy.minWithdrawalMessage(minimum),
                  errorText: _errors['amount'],
                ),
              ),
              const SizedBox(height: GarajiSpacing.md),
              TextField(
                controller: _bankName,
                enabled: canWithdraw,
                maxLength: 100,
                decoration: InputDecoration(
                  labelText: 'اسم المصرف',
                  errorText: _errors['bank_name'],
                  counterText: '',
                ),
              ),
              const SizedBox(height: GarajiSpacing.md),
              TextField(
                controller: _accountNumber,
                enabled: canWithdraw,
                maxLength: 50,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(
                  labelText: 'رقم الحساب',
                  errorText: _errors['account_number'],
                  counterText: '',
                ),
              ),
              const SizedBox(height: GarajiSpacing.md),
              TextField(
                controller: _accountHolder,
                enabled: canWithdraw,
                maxLength: 100,
                decoration: InputDecoration(
                  labelText: 'اسم صاحب الحساب',
                  errorText: _errors['account_holder'],
                  counterText: '',
                ),
              ),
              const SizedBox(height: GarajiSpacing.sm),
              Text(
                'يُحجز المبلغ من رصيدك فور الطلب، ويُحوَّل إلى حسابك بعد المراجعة. '
                'وإن رُفض الطلب يعود المبلغ إلى محفظتك.',
                style: GarajiText.caption.copyWith(color: context.appMuted),
              ),
              const SizedBox(height: GarajiSpacing.xl),
              PrimaryButton(
                label: 'إرسال طلب السحب',
                icon: Icons.outbox_outlined,
                onPressed: canWithdraw && _filled ? _submit : null,
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _submit() async {
    final outcome = await ref.read(walletProvider.notifier).requestWithdrawal(
          amount: WalletPolicy.parseAmount(_amount.text),
          bankName: _bankName.text,
          accountNumber: _accountNumber.text,
          accountHolder: _accountHolder.text,
        );
    if (!mounted) return;

    switch (outcome) {
      case WalletSucceeded():
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم إرسال طلب السحب — يُحوَّل المبلغ بعد المراجعة'),
          ),
        );
        context.pop();
      case WalletRejected(:final field, :final messageAr) when field != null:
        setState(() => _errors[field] = messageAr);
      case WalletRejected(:final messageAr):
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(messageAr)));
    }
  }
}

final _digitsOnly = TextInputFormatter.withFunction((oldValue, newValue) {
  final text =
      ArabicDigits.toWestern(newValue.text).replaceAll(RegExp('[^0-9]'), '');
  return TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
});

class _Limits extends StatelessWidget {
  const _Limits({required this.available, required this.minimum});

  final int available;
  final int minimum;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.appSurfaceAlt,
        borderRadius: GarajiRadii.cardRadius,
      ),
      child: Row(
        children: [
          Expanded(
            child: _Limit(label: 'الرصيد المتاح', value: Money.iqd(available)),
          ),
          Expanded(
            child: _Limit(label: 'الحد الأدنى للسحب', value: Money.iqd(minimum)),
          ),
        ],
      ),
    );
  }
}

class _Limit extends StatelessWidget {
  const _Limit({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GarajiText.caption.copyWith(color: context.appMuted)),
        const SizedBox(height: GarajiSpacing.xs),
        Text(
          value,
          textDirection: TextDirection.rtl,
          style: GarajiText.number.copyWith(fontSize: 16),
        ),
      ],
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.palette.warning.withValues(alpha: 0.12),
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(color: context.palette.warning),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: context.palette.warning),
          const SizedBox(width: GarajiSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
