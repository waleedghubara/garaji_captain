import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../picked_image.dart';
import 'field_error_text.dart';

class ImagePickTile extends StatelessWidget {
  const ImagePickTile({
    required this.label,
    required this.required,
    required this.onPick,
    this.picked,
    this.currentUrl,
    this.errorText,
    this.onClear,
    super.key,
  });

  final String label;
  final bool required;
  final PickedImage? picked;

  final String? currentUrl;
  final String? errorText;
  final Future<void> Function(ImageSourceKind source) onPick;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final chosen = picked;
    final hasCurrent = (currentUrl ?? '').isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: GarajiText.body1),
            if (required)
              Text(
                ' *',
                style: GarajiText.body1
                    .copyWith(color: Theme.of(context).colorScheme.error),
              )
            else
              Text(
                ' (اختياري)',
                style: GarajiText.caption.copyWith(color: context.appMuted),
              ),
          ],
        ),
        const SizedBox(height: GarajiSpacing.sm),
        if (chosen != null || hasCurrent) ...[
          ClipRRect(
            borderRadius: GarajiRadii.cardRadius,
            child: SizedBox(
              height: 150,
              width: double.infinity,
              child: chosen != null
                  ? Image.file(
                      File(chosen.path),
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _Placeholder(),
                    )
                  : CachedNetworkImage(
                      imageUrl: currentUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => _Placeholder(),
                      errorWidget: (_, _, _) => _Placeholder(),
                    ),
            ),
          ),
          const SizedBox(height: GarajiSpacing.sm),
        ],
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: (chosen != null || hasCurrent) ? 'تغيير' : 'من المعرض',
                icon: Icons.photo_library_outlined,
                onPressed: () => onPick(ImageSourceKind.gallery),
              ),
            ),
            const SizedBox(width: GarajiSpacing.sm),
            Expanded(
              child: SecondaryButton(
                label: 'الكاميرا',
                icon: Icons.photo_camera_outlined,
                onPressed: () => onPick(ImageSourceKind.camera),
              ),
            ),
            if (chosen != null && onClear != null)
              IconButton(
                tooltip: 'إزالة',
                icon: const Icon(Icons.close),
                onPressed: onClear,
              ),
          ],
        ),
        if (errorText != null) FieldErrorText(errorText!),
      ],
    );
  }
}

class _Placeholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) => ColoredBox(
        color: context.appSurfaceAlt,
        child: Center(
          child: Icon(Icons.image_outlined, size: 40, color: context.appMuted),
        ),
      );
}
