import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import 'wallet_policy.dart';
import 'wallet_provider.dart';

class RechargeCodeScreen extends ConsumerStatefulWidget {
  const RechargeCodeScreen({super.key});

  @override
  ConsumerState<RechargeCodeScreen> createState() => _RechargeCodeScreenState();
}

class _RechargeCodeScreenState extends ConsumerState<RechargeCodeScreen> {
  final _code = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    _code.addListener(() {
      if (_error != null) setState(() => _error = null);
      setState(() {});
    });
  }

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  bool get _complete => WalletPolicy.isCodeComplete(_code.text);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('شحن بالكود')),
      body: ListView(
        padding: const EdgeInsets.all(GarajiSpacing.lg),
        children: [
          Text(
            'أدخل كود الشحن المكوّن من ${WalletPolicy.codeLength} أرقام',
            style: GarajiText.body1,
          ),
          const SizedBox(height: GarajiSpacing.lg),
          TextField(
            controller: _code,
            autofocus: true,
            keyboardType: TextInputType.number,
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.center,
            maxLength: WalletPolicy.codeLength,
            style: GarajiText.number.copyWith(fontSize: 26, letterSpacing: 4),
            inputFormatters: [
              TextInputFormatter.withFunction((oldValue, newValue) {
                var text = WalletPolicy.normalizeCode(newValue.text);
                if (text.length > WalletPolicy.codeLength) {
                  text = text.substring(0, WalletPolicy.codeLength);
                }
                return TextEditingValue(
                  text: text,
                  selection: TextSelection.collapsed(offset: text.length),
                );
              }),
            ],
            onSubmitted: (_) => _complete ? _submit() : null,
            decoration: InputDecoration(
              hintText: '0000000000',
              errorText: _error,
              counterText: '',
            ),
          ),
          const SizedBox(height: GarajiSpacing.xl),
          PrimaryButton(
            label: 'شحن المحفظة',
            icon: Icons.add_card_outlined,
            onPressed: _complete ? _submit : null,
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    final outcome =
        await ref.read(walletProvider.notifier).redeemCode(_code.text);
    if (!mounted) return;

    switch (outcome) {
      case WalletSucceeded(:final recharge):
        unawaited(
          _showSuccess(recharge).then((_) {
            if (mounted) context.pop();
          }),
        );
      case WalletRejected(:final field, :final messageAr)
          when field == 'code':
        setState(() => _error = messageAr);
      case WalletRejected(:final messageAr):
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(messageAr)));
    }
  }

  Future<void> _showSuccess(RechargeResult? result) => showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          icon: Icon(
            Icons.check_circle_outline,
            color: context.palette.success,
            size: 40,
          ),
          title: const Text('تم شحن المحفظة'),
          content: result == null
              ? null
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '+${Money.iqd(result.amount)}',
                      textDirection: TextDirection.rtl,
                      style: GarajiText.number.copyWith(
                        fontSize: 24,
                        color: context.palette.success,
                      ),
                    ),
                    const SizedBox(height: GarajiSpacing.sm),
                    Text('رصيدك الآن ${Money.iqd(result.balance)}'),
                  ],
                ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('تمام'),
            ),
          ],
        ),
      );
}
