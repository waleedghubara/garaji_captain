import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../trip/cancellation_reasons_provider.dart';

typedef ReleaseChoice = ({int? reasonId, String? note});

Future<ReleaseChoice?> showReleaseMailSheet(BuildContext context) =>
    showModalBottomSheet<ReleaseChoice>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const _ReleaseMailSheet(),
    );

class _ReleaseMailSheet extends ConsumerStatefulWidget {
  const _ReleaseMailSheet();

  @override
  ConsumerState<_ReleaseMailSheet> createState() => _ReleaseMailSheetState();
}

class _ReleaseMailSheetState extends ConsumerState<_ReleaseMailSheet> {
  int? _reasonId;
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reasons = ref.watch(cancellationReasonsForProvider('mail_captain'));

    return BottomSheetScaffold(
      title: 'إلغاء القبول',
      actions: [
        SecondaryButton(
          label: 'تراجع',
          onPressed: () async => Navigator.of(context).pop(),
        ),
        PrimaryButton(
          label: 'تأكيد إلغاء القبول',
          danger: true,
          onPressed: () async => Navigator.of(context).pop((
            reasonId: _reasonId,
            note: _note.text.trim().isEmpty ? null : _note.text.trim(),
          )),
        ),
      ],
      child: ListView(
        shrinkWrap: true,
        children: [
          Container(
            padding: const EdgeInsets.all(GarajiSpacing.md),
            decoration: BoxDecoration(
              color: context.palette.info.withValues(alpha: 0.10),
              borderRadius: GarajiRadii.cardRadius,
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: context.palette.info),
                SizedBox(width: GarajiSpacing.sm),
                Expanded(
                  child: Text(
                    'يعود الطلب متاحاً للكباتن الآخرين ولا يُلغى على المرسل.',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: GarajiSpacing.sm),
          reasons.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(GarajiSpacing.md),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, _) => Text(
              'تعذّر تحميل الأسباب — يمكنك المتابعة بلا سبب',
              style: GarajiText.caption.copyWith(color: context.appMuted),
            ),
            data: (items) => RadioGroup<int>(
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
          ),
          const SizedBox(height: GarajiSpacing.sm),
          TextField(
            controller: _note,
            maxLength: 500,
            maxLines: 2,
            decoration: const InputDecoration(labelText: 'ملاحظة (اختياري)'),
          ),
        ],
      ),
    );
  }
}
