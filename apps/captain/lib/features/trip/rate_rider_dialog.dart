import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

Future<void> showCashReminder(
  BuildContext context, {
  required int amount,
}) =>
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: Icon(Icons.payments, color: context.palette.success, size: 40),
        title: const Text('استلم الأجرة'),
        content: Text(
          'استلم ${Money.iqd(amount)} من الراكب',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('استلمت'),
          ),
        ],
      ),
    );

Future<({int stars, String? comment})?> showRateRiderDialog(
  BuildContext context, {
  required String riderName,
}) =>
    showDialog<({int stars, String? comment})?>(
      context: context,
      builder: (context) => _RateRiderDialog(riderName: riderName),
    );

class _RateRiderDialog extends StatefulWidget {
  const _RateRiderDialog({required this.riderName});

  final String riderName;

  @override
  State<_RateRiderDialog> createState() => _RateRiderDialogState();
}

class _RateRiderDialogState extends State<_RateRiderDialog> {
  int _stars = 0;
  final _comment = TextEditingController();

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('كيف كانت رحلتك مع ${widget.riderName}؟'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: StarRating(
              value: _stars.toDouble(),
              size: 36,
              onChanged: (value) => setState(() => _stars = value),
            ),
          ),
          const SizedBox(height: GarajiSpacing.md),
          TextField(
            controller: _comment,
            maxLength: 300,
            decoration: const InputDecoration(
              labelText: 'ملاحظة (اختياري)',
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('تخطّي'),
        ),
        FilledButton(
          onPressed: _stars == 0
              ? null
              : () => Navigator.of(context).pop((
                    stars: _stars,
                    comment: _comment.text.trim().isEmpty
                        ? null
                        : _comment.text.trim(),
                  )),
          child: const Text('إرسال'),
        ),
      ],
    );
  }
}
