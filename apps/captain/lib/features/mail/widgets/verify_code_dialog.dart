import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../mail_policy.dart';
import '../mail_provider.dart';

Future<bool?> showVerifyCodeDialog(BuildContext context, {required int requestId}) =>
    showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => VerifyCodeDialog(requestId: requestId),
    );

class VerifyCodeDialog extends ConsumerStatefulWidget {
  const VerifyCodeDialog({required this.requestId, super.key});

  final int requestId;

  @override
  ConsumerState<VerifyCodeDialog> createState() => _VerifyCodeDialogState();
}

class _VerifyCodeDialogState extends ConsumerState<VerifyCodeDialog> {
  final _code = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _code.addListener(() => setState(() => _error = null));
  }

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final code = _code.text.trim();
    if (!MailPolicy.isSubmittableCode(code)) {
      setState(() => _error = 'أدخل الرمز كما أعطاه المستلم (${MailPolicy.minCodeLength}–${MailPolicy.codeLength} أرقام)');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final outcome =
        await ref.read(mailDetailsProvider(widget.requestId).notifier).verify(code);
    if (!mounted) return;
    switch (outcome) {
      case MailUpdated():
        Navigator.of(context).pop(true);
      case MailWrongCode():
        setState(() {
          _busy = false;
          _error = 'الرمز غير صحيح — اطلبه من المستلم ثانيةً';
        });
      case MailRejected(:final messageAr):
        setState(() {
          _busy = false;
          _error = messageAr;
        });
      case MailTaken():
        setState(() {
          _busy = false;
          _error = MailPolicy.takenMessageAr;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('رمز التسليم'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'اطلب من المستلم الرمزَ الذي وصله من المرسل وأدخله هنا. لا يُسجَّل '
            'التسليم ولا يتحرّك المال إلّا بالرمز الصحيح.',
            style: GarajiText.body2.copyWith(color: context.appMuted),
          ),
          const SizedBox(height: GarajiSpacing.md),
          OtpField(
            controller: _code,
            enabled: !_busy,
            onCompleted: (_) => _submit(),
          ),
          if (_error != null) ...[
            const SizedBox(height: GarajiSpacing.sm),
            Text(
              _error!,
              style: GarajiText.caption.copyWith(color: context.palette.error),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: const Text('تراجع'),
        ),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: _busy
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('تأكيد التسليم'),
        ),
      ],
    );
  }
}
