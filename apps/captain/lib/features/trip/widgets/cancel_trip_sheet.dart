import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../cancellation_reasons_provider.dart';

typedef CancelChoice = ({int reasonId, String? note});

Future<CancelChoice?> showCancelTripSheet(BuildContext context) =>
    showModalBottomSheet<CancelChoice>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const _CancelTripSheet(),
    );

class _CancelTripSheet extends ConsumerStatefulWidget {
  const _CancelTripSheet();

  @override
  ConsumerState<_CancelTripSheet> createState() => _CancelTripSheetState();
}

class _CancelTripSheetState extends ConsumerState<_CancelTripSheet> {
  int? _reasonId;
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reasons = ref.watch(captainCancellationReasonsProvider);

    return BottomSheetScaffold(
      title: 'إلغاء الرحلة',
      actions: [
        SecondaryButton(
          label: 'تراجع',
          onPressed: () async => Navigator.of(context).pop(),
        ),
        PrimaryButton(
          label: 'تأكيد الإلغاء',
          danger: true,
          onPressed: _reasonId == null
              ? null
              : () async => Navigator.of(context).pop((
                    reasonId: _reasonId!,
                    note: _note.text.trim().isEmpty ? null : _note.text.trim(),
                  )),
        ),
      ],
      child: reasons.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(GarajiSpacing.xl),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async =>
              ref.invalidate(captainCancellationReasonsProvider),
        ),
        data: (items) => ListView(
          shrinkWrap: true,
          children: [
            RadioGroup<int>(
              groupValue: _reasonId,
              onChanged: (value) => setState(() => _reasonId = value),
              child: Column(
                children: [
                  for (final reason in items)
                    RadioListTile<int>(
                      value: reason.id,
                      title: Text(reason.textAr),
                      contentPadding: EdgeInsets.zero,
                    ),
                ],
              ),
            ),
            const SizedBox(height: GarajiSpacing.sm),
            TextField(
              controller: _note,
              maxLength: 500,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'ملاحظة (اختياري)',
              ),
            ),
            const SizedBox(height: GarajiSpacing.sm),
            const _CancellationWarning(),
          ],
        ),
      ),
    );
  }
}

class _CancellationWarning extends StatelessWidget {
  const _CancellationWarning();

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
          Icon(Icons.warning_amber_rounded, color: context.palette.warning),
          SizedBox(width: GarajiSpacing.sm),
          Expanded(
            child: Text(
              'الإلغاء المتكرر بعد القبول قد يؤدي إلى إيقاف حسابك',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
