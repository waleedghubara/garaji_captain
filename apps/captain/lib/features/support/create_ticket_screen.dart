import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../shared/widgets/field_error_text.dart';
import 'support_policy.dart';
import 'support_provider.dart';

class CreateTicketScreen extends ConsumerStatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  ConsumerState<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends ConsumerState<CreateTicketScreen> {
  String? _category;
  final _subject = TextEditingController();
  final _description = TextEditingController();
  final _errors = <String, String>{};
  bool _attempted = false;

  @override
  void initState() {
    super.initState();
    _subject.addListener(() => setState(() => _errors.remove('subject')));
    _description.addListener(() => setState(() => _errors.remove('description')));
  }

  @override
  void dispose() {
    _subject.dispose();
    _description.dispose();
    super.dispose();
  }

  Map<String, String> get _localErrors => SupportPolicy.validateTicket(
        category: _category,
        subject: _subject.text,
        description: _description.text,
      );

  String? _errorFor(String field) =>
      _errors[field] ?? (_attempted ? _localErrors[field] : null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تذكرة جديدة')),
      body: ListView(
        padding: const EdgeInsets.all(GarajiSpacing.lg),
        children: [
          Text('نوع المشكلة', style: GarajiText.body1),
          const SizedBox(height: GarajiSpacing.sm),
          Wrap(
            spacing: GarajiSpacing.sm,
            runSpacing: GarajiSpacing.sm,
            children: [
              for (final category in SupportPolicy.categories)
                ChoiceChip(
                  label: Text(category.labelAr),
                  selected: _category == category.key,
                  onSelected: (_) => setState(() {
                    _category = category.key;
                    _errors.remove('category');
                  }),
                ),
            ],
          ),
          if (_errorFor('category') != null) FieldErrorText(_errorFor('category')!),
          const SizedBox(height: GarajiSpacing.lg),
          TextField(
            controller: _subject,
            maxLength: SupportPolicy.maxSubject,
            decoration: InputDecoration(
              labelText: 'الموضوع',
              hintText: 'مثال: لم تُحسب أجرة رحلة الأمس',
              errorText: _errorFor('subject'),
            ),
          ),
          const SizedBox(height: GarajiSpacing.md),
          TextField(
            controller: _description,
            maxLength: SupportPolicy.maxDescription,
            maxLines: 6,
            decoration: InputDecoration(
              labelText: 'وصف المشكلة',
              hintText: 'ما الذي حدث، ومتى، ورقم الرحلة إن وُجد',
              errorText: _errorFor('description'),
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: GarajiSpacing.xl),
          PrimaryButton(
            label: 'إرسال التذكرة',
            icon: Icons.send_outlined,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    setState(() => _attempted = true);
    if (_localErrors.isNotEmpty) return;

    final outcome = await ref.read(supportTicketsProvider.notifier).create(
          category: _category,
          subject: _subject.text,
          description: _description.text,
        );
    if (!mounted) return;

    switch (outcome) {
      case TicketCreated(:final ticket):
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم إنشاء التذكرة — سنردّ عليك هنا')),
        );
        context.pushReplacement(Routes.supportTicket(ticket.id));
      case SupportRejected(:final field, :final messageAr) when field != null:
        setState(() => _errors[field] = messageAr);
      case SupportRejected(:final messageAr):
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(messageAr)));
      case ReplySent():
        break;
    }
  }
}
