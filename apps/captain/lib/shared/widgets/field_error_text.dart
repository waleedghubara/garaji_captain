import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

class FieldErrorText extends StatelessWidget {
  const FieldErrorText(this.message, {super.key});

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
