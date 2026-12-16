import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/formats/digits.dart';
import '../l10n/formats/phone.dart';
import '../l10n/strings/common.dart';
import '../theme/garaji_text.dart';
import '../theme/garaji_theme.dart';

class PhoneField extends StatelessWidget {
  const PhoneField({
    required this.controller,
    this.enabled = true,
    this.autofocus = false,
    this.onSubmitted,
    this.errorText,
    super.key,
  });

  final TextEditingController controller;
  final bool enabled;
  final bool autofocus;
  final ValueChanged<String>? onSubmitted;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      autofocus: autofocus,
      keyboardType: TextInputType.phone,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.left,
      maxLength: 10,
      autofillHints: const [AutofillHints.telephoneNumber],
      inputFormatters: [
        TextInputFormatter.withFunction((oldValue, newValue) {
          var text = ArabicDigits.toWestern(newValue.text)
              .replaceAll(RegExp(r'[^0-9]'), '');
          if (text.startsWith('0')) text = text.substring(1);
          return TextEditingValue(
            text: text,
            selection: TextSelection.collapsed(offset: text.length),
          );
        }),
      ],
      onFieldSubmitted: onSubmitted,
      validator: (value) => PhoneFormat.isValidIraq(value ?? '')
          ? null
          : GarajiStrings.phoneInvalid,
      decoration: InputDecoration(
        labelText: GarajiStrings.phoneLabel,
        hintText: GarajiStrings.phoneHint,
        errorText: errorText,
        counterText: '',
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: GarajiSpacing.md),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '+964',
                textDirection: TextDirection.ltr,
                style: GarajiText.body1.copyWith(fontWeight: FontWeight.w700, color: context.appText),
              ),
              const SizedBox(width: GarajiSpacing.sm),
              Container(width: 1, height: 24, color: context.appBorder),
            ],
          ),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 64),
      ),
    );
  }
}

class OtpField extends StatefulWidget {
  const OtpField({
    required this.onCompleted,
    this.length = 6,
    this.enabled = true,
    this.controller,
    super.key,
  });

  final ValueChanged<String> onCompleted;
  final int length;
  final bool enabled;
  final TextEditingController? controller;

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  late final TextEditingController _controller =
      widget.controller ?? TextEditingController();
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_repaint);
  }

  void _repaint() => setState(() {});

  @override
  void dispose() {
    _focus
      ..removeListener(_repaint)
      ..dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return SizedBox(
      height: 58,
      child: Stack(
        children: [
          Positioned.fill(
            child: ValueListenableBuilder<TextEditingValue>(
              valueListenable: _controller,
              builder: (context, value, _) => Row(
                textDirection: TextDirection.ltr,
                children: [
                  for (var i = 0; i < widget.length; i++) ...[
                    if (i > 0) const SizedBox(width: GarajiSpacing.sm),
                    Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: context.appSurfaceAlt,
                          borderRadius: BorderRadius.circular(GarajiRadii.sm),
                          border: Border.all(
                            color: _focus.hasFocus && widget.enabled && i == value.text.length.clamp(0, widget.length - 1)
                                ? primary
                                : Colors.transparent,
                            width: 1.6,
                          ),
                        ),
                        child: Text(
                          i < value.text.length ? value.text[i] : '',
                          style: GarajiText.number.copyWith(fontSize: 24, color: context.appText),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _controller,
                focusNode: _focus,
                enabled: widget.enabled,
                autofocus: true,
                keyboardType: TextInputType.number,
                textDirection: TextDirection.ltr,
                maxLength: widget.length,
                showCursor: false,
                enableInteractiveSelection: false,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [
                  TextInputFormatter.withFunction((oldValue, newValue) {
                    final text = ArabicDigits.toWestern(newValue.text)
                        .replaceAll(RegExp(r'[^0-9]'), '');
                    return TextEditingValue(
                      text: text,
                      selection: TextSelection.collapsed(offset: text.length),
                    );
                  }),
                ],
                onChanged: (value) {
                  if (value.length == widget.length) widget.onCompleted(value);
                },
                decoration: const InputDecoration(
                  counterText: '',
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GovernorateBadge extends StatelessWidget {
  const GovernorateBadge({required this.nameAr, this.inService = true,
      super.key,});

  final String? nameAr;
  final bool inService;

  @override
  Widget build(BuildContext context) {
    final outside = !inService || (nameAr == null || nameAr!.isEmpty);
    final color = outside ? Theme.of(context).colorScheme.error
                          : Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.md,
        vertical: GarajiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(GarajiRadii.sm),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(outside ? Icons.location_off_outlined : Icons.place_outlined,
              size: 16, color: color,),
          const SizedBox(width: GarajiSpacing.xs),
          Text(
            outside ? GarajiStrings.outsideServiceArea : nameAr!,
            style: GarajiText.caption.copyWith(
              color: context.appText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
