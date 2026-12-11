import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:garaji_core/garaji_core.dart';

import '../picked_image.dart';
import '../widgets/field_error_text.dart';
import '../widgets/image_pick_tile.dart';
import 'dynamic_fields_policy.dart';

class DynamicFieldInput extends StatefulWidget {
  const DynamicFieldInput({
    required this.field,
    required this.onChanged,
    required this.onPick,
    this.value = '',
    this.picked,
    this.currentUrl,
    this.errorText,
    this.onClearImage,
    this.clearable = true,
    super.key,
  });

  final RegistrationField field;

  final String value;
  final ValueChanged<String> onChanged;

  final PickedImage? picked;

  final String? currentUrl;
  final Future<void> Function(ImageSourceKind source) onPick;
  final VoidCallback? onClearImage;
  final String? errorText;

  final bool clearable;

  @override
  State<DynamicFieldInput> createState() => _DynamicFieldInputState();
}

class _DynamicFieldInputState extends State<DynamicFieldInput> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(DynamicFieldInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _label =>
      widget.field.required ? widget.field.label : '${widget.field.label} (اختياري)';

  @override
  Widget build(BuildContext context) {
    final field = widget.field;
    return switch (field.type) {
      RegistrationFieldType.image => ImagePickTile(
          label: field.label,
          required: field.required,
          picked: widget.picked,
          currentUrl: widget.currentUrl,
          errorText: widget.errorText,
          onPick: widget.onPick,
          onClear: widget.onClearImage,
        ),
      RegistrationFieldType.date => _date(context),
      RegistrationFieldType.select => _select(),
      _ => _text(),
    };
  }

  Widget _text() {
    final field = widget.field;
    final number = field.type == RegistrationFieldType.number;
    return TextField(
      controller: _controller,
      keyboardType: number ? TextInputType.number : TextInputType.text,
      inputFormatters: number ? [_digitsOnly] : null,
      maxLength: field.maxLength,
      textDirection: number ? TextDirection.ltr : null,
      textInputAction: TextInputAction.next,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        labelText: _label,
        helperText: field.hint,
        errorText: widget.errorText,
        counterText: '',
      ),
    );
  }

  Widget _select() {
    final field = widget.field;
    final current = field.options.contains(widget.value) ? widget.value : null;
    return DropdownButtonFormField<String>(
      key: ValueKey('${field.key}:$current'),
      initialValue: current,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: _label,
        helperText: field.hint,
        errorText: widget.errorText,
      ),
      items: [
        for (final option in field.options)
          DropdownMenuItem(value: option, child: Text(option)),
      ],
      onChanged: (value) => widget.onChanged(value ?? ''),
    );
  }

  Widget _date(BuildContext context) {
    final field = widget.field;
    final value = DynamicFieldsPolicy.parseDate(widget.value);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event_outlined),
          title: Text(_label),
          subtitle: Text(
            value == null
                ? (field.hint ?? 'غير محدّد')
                : DynamicFieldsPolicy.displayDate(value),
          ),
          trailing: value == null || !widget.clearable
              ? const Icon(Icons.chevron_right)
              : IconButton(
                  tooltip: 'مسح',
                  icon: const Icon(Icons.close),
                  onPressed: () => widget.onChanged(''),
                ),
          onTap: () async {
            final now = DateTime.now();
            var first = DateTime(now.year - 80);
            if (value != null && value.isBefore(first)) first = value;
            var last = DateTime(now.year + 20);
            if (value != null && value.isAfter(last)) last = value;
            final picked = await showDatePicker(
              context: context,
              initialDate: value ?? now,
              firstDate: first,
              lastDate: last,
              helpText: field.label,
            );
            if (picked != null) {
              widget.onChanged(DynamicFieldsPolicy.formatDate(picked));
            }
          },
        ),
        if (widget.errorText case final message?) FieldErrorText(message),
      ],
    );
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
