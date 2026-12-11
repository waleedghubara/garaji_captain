import 'package:flutter/material.dart';

import '../theme/garaji_theme.dart';

class GarajiBrandMark extends StatelessWidget {
  const GarajiBrandMark({
    required this.image,
    required this.semanticLabel,
    this.size = 168,
    super.key,
  });

  final ImageProvider image;

  final String semanticLabel;

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.13),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: context.palette.accent.withValues(alpha: 0.35), width: 2),
        boxShadow: [
          BoxShadow(
            color: context.palette.accent.withValues(alpha: 0.35),
            blurRadius: size * 0.28,
            spreadRadius: size * 0.02,
          ),
        ],
      ),
      child: Image(image: image, fit: BoxFit.contain, semanticLabel: semanticLabel),
    );
  }
}
