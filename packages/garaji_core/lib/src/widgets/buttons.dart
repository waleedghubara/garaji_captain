import 'package:flutter/material.dart';

import '../theme/garaji_text.dart';
import '../theme/garaji_theme.dart';

class PrimaryButton extends StatefulWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.loading = false,
    this.icon,
    this.trailingIcon,
    this.danger = false,
    this.expanded = true,
    super.key,
  }) : assert(trailingIcon == null || expanded, 'أيقونةُ الطرف تحتاج زرّاً بعرض الصفّ');

  final String label;
  final Future<void> Function()? onPressed;
  final bool loading;
  final IconData? icon;

  final IconData? trailingIcon;
  final bool danger;
  final bool expanded;

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool _busy = false;

  bool get _disabled => widget.onPressed == null || widget.loading || _busy;

  Future<void> _handle() async {
    if (_disabled) return;
    setState(() => _busy = true);
    try {
      await widget.onPressed!();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final showSpinner = widget.loading || _busy;
    final button = ElevatedButton(
      onPressed: _disabled ? null : _handle,
      style: widget.danger
          ? ElevatedButton.styleFrom(
              backgroundColor: context.palette.error,
              foregroundColor: context.palette.onStatus,
              elevation: 0,
              minimumSize: const Size.fromHeight(GarajiSizes.buttonHeight),
              textStyle: GarajiText.button.copyWith(fontWeight: FontWeight.w700),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(GarajiRadii.button)),
              ),
            )
          : null,
      child: showSpinner
          ? const SizedBox(
              height: 22,
              width: 22,
              child: CircularProgressIndicator(strokeWidth: 2.4),
            )
          : _label(),
    );
    return widget.expanded ? SizedBox(width: double.infinity, child: button)
                           : button;
  }

  Widget _label() {
    final label = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.icon != null) ...[
          Icon(widget.icon, size: 20),
          const SizedBox(width: GarajiSpacing.sm),
        ],
        Flexible(
          child: Text(widget.label, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
    if (widget.trailingIcon == null) return label;
    const iconSize = 20.0;
    return Row(
      children: [
        const SizedBox(width: iconSize),
        Expanded(child: label),
        Icon(widget.trailingIcon, size: iconSize),
      ],
    );
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.expanded = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final button = OutlinedButton(
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20),
            const SizedBox(width: GarajiSpacing.sm),
          ],
          Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}
