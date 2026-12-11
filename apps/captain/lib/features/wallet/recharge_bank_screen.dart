import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import 'receipt_picker.dart';
import 'wallet_policy.dart';
import 'wallet_provider.dart';

class RechargeBankScreen extends ConsumerStatefulWidget {
  const RechargeBankScreen({super.key});

  @override
  ConsumerState<RechargeBankScreen> createState() => _RechargeBankScreenState();
}

class _RechargeBankScreenState extends ConsumerState<RechargeBankScreen> {
  int? _accountId;
  final _amount = TextEditingController();
  PickedReceipt? _receipt;
  final _errors = <String, String>{};

  @override
  void initState() {
    super.initState();
    _amount.addListener(() => setState(() => _errors.remove('amount')));
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  bool get _ready =>
      _accountId != null &&
      WalletPolicy.bankRechargeAmountError(
            WalletPolicy.parseAmount(_amount.text),
          ) ==
          null &&
      _receipt != null;

  @override
  Widget build(BuildContext context) {
    final accounts = ref.watch(bankAccountsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('شحن بتحويل بنكي')),
      body: accounts.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(bankAccountsProvider),
        ),
        data: (items) => items.isEmpty
            ? const EmptyState(
                title: 'لا حسابات متاحة حالياً',
                message: 'تواصل مع الدعم أو استعمل الشحن بالكود.',
                icon: Icons.account_balance_outlined,
              )
            : ListView(
                padding: const EdgeInsets.all(GarajiSpacing.lg),
                children: [
                  const _Intro(),
                  const SizedBox(height: GarajiSpacing.lg),
                  Text('الحساب الذي حوّلت إليه', style: GarajiText.body1),
                  RadioGroup<int>(
                    groupValue: _accountId,
                    onChanged: (value) => setState(() {
                      _accountId = value;
                      _errors.remove('bank_account_id');
                    }),
                    child: Column(
                      children: [
                        for (final account in items)
                          _AccountTile(account: account),
                      ],
                    ),
                  ),
                  if (_errors['bank_account_id'] != null)
                    _FieldError(_errors['bank_account_id']!),
                  const SizedBox(height: GarajiSpacing.lg),
                  TextField(
                    controller: _amount,
                    keyboardType: TextInputType.number,
                    textDirection: TextDirection.ltr,
                    inputFormatters: [_digitsOnly],
                    decoration: InputDecoration(
                      labelText: 'المبلغ المحوَّل (د.ع)',
                      helperText:
                          'أدنى مبلغ ${Money.iqd(WalletPolicy.minBankRechargeAmount)}',
                      errorText: _errors['amount'],
                    ),
                  ),
                  const SizedBox(height: GarajiSpacing.lg),
                  _ReceiptField(
                    receipt: _receipt,
                    errorText: _errors['receipt'],
                    onPick: _pick,
                  ),
                  const SizedBox(height: GarajiSpacing.xl),
                  PrimaryButton(
                    label: 'إرسال طلب الشحن',
                    icon: Icons.send_outlined,
                    onPressed: _ready ? _submit : null,
                  ),
                ],
              ),
      ),
    );
  }

  Future<void> _pick(ReceiptSource source) async {
    try {
      final picked = await ref.read(receiptPickerProvider)(source);
      if (!mounted || picked == null) return;

      final error = WalletPolicy.receiptError(sizeBytes: picked.sizeBytes);
      setState(() {
        _receipt = error == null ? picked : null;
        if (error == null) {
          _errors.remove('receipt');
        } else {
          _errors['receipt'] = error;
        }
      });
    } on PlatformException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(describePickerError(error, source))),
      );
    }
  }

  Future<void> _submit() async {
    final outcome = await ref.read(walletProvider.notifier).submitBankRecharge(
          bankAccountId: _accountId,
          amount: WalletPolicy.parseAmount(_amount.text),
          receipt: _receipt,
        );
    if (!mounted) return;

    switch (outcome) {
      case WalletSucceeded():
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم إرسال طلب الشحن — يُضاف الرصيد بعد موافقة الإدارة'),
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

class _Intro extends StatelessWidget {
  const _Intro();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.palette.info.withValues(alpha: 0.10),
        borderRadius: GarajiRadii.cardRadius,
      ),
      child: Text(
        'حوّل المبلغ إلى أحد الحسابات التالية، ثمّ أرفق صورة الوصل. '
        'يُضاف الرصيد إلى محفظتك بعد موافقة الإدارة على الطلب.',
        style: GarajiText.body2,
      ),
    );
  }
}

class _AccountTile extends StatelessWidget {
  const _AccountTile({required this.account});

  final BankAccount account;

  @override
  Widget build(BuildContext context) {
    return RadioListTile<int>(
      value: account.id,
      contentPadding: EdgeInsets.zero,
      title: Text(account.bankName),
      subtitle: Text(
        '${account.accountNumber} · ${account.accountName}',
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.right,
      ),
      secondary: IconButton(
        tooltip: 'نسخ رقم الحساب',
        icon: const Icon(Icons.copy_outlined),
        onPressed: () async {
          await Clipboard.setData(ClipboardData(text: account.accountNumber));
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم نسخ رقم الحساب')),
          );
        },
      ),
    );
  }
}

class _ReceiptField extends StatelessWidget {
  const _ReceiptField({
    required this.receipt,
    required this.errorText,
    required this.onPick,
  });

  final PickedReceipt? receipt;
  final String? errorText;
  final Future<void> Function(ReceiptSource source) onPick;

  @override
  Widget build(BuildContext context) {
    final chosen = receipt;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('صورة الوصل', style: GarajiText.body1),
        const SizedBox(height: GarajiSpacing.sm),
        if (chosen != null) ...[
          ClipRRect(
            borderRadius: GarajiRadii.cardRadius,
            child: Image.file(
              File(chosen.path),
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                height: 180,
                color: context.appSurfaceAlt,
                alignment: Alignment.center,
                child: const Icon(Icons.image_outlined, size: 40),
              ),
            ),
          ),
          const SizedBox(height: GarajiSpacing.sm),
        ],
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: chosen == null ? 'من المعرض' : 'تغيير الصورة',
                icon: Icons.photo_library_outlined,
                onPressed: () => onPick(ReceiptSource.gallery),
              ),
            ),
            const SizedBox(width: GarajiSpacing.sm),
            Expanded(
              child: SecondaryButton(
                label: 'الكاميرا',
                icon: Icons.photo_camera_outlined,
                onPressed: () => onPick(ReceiptSource.camera),
              ),
            ),
          ],
        ),
        if (errorText != null) _FieldError(errorText!),
      ],
    );
  }
}

class _FieldError extends StatelessWidget {
  const _FieldError(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: GarajiSpacing.sm),
      child: Text(
        message,
        style: GarajiText.caption
            .copyWith(color: Theme.of(context).colorScheme.error),
      ),
    );
  }
}
