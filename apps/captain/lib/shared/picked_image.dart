import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

enum ImageSourceKind { gallery, camera }

class PickedImage {
  const PickedImage({required this.path, required this.sizeBytes});

  final String path;
  final int sizeBytes;
}

typedef PickImage = Future<PickedImage?> Function(ImageSourceKind source);

Future<PickedImage?> pickImageWithImagePicker(ImageSourceKind source) async {
  final picked = await ImagePicker().pickImage(
    source: source == ImageSourceKind.camera
        ? ImageSource.camera
        : ImageSource.gallery,
    imageQuality: 85,
    maxWidth: 1600,
    maxHeight: 1600,
  );
  if (picked == null) return null;

  return PickedImage(
    path: picked.path,
    sizeBytes: await File(picked.path).length(),
  );
}

final imagePickerProvider =
    Provider<PickImage>((ref) => pickImageWithImagePicker);

String describePickerError(PlatformException error, ImageSourceKind source) {
  final what = source == ImageSourceKind.camera ? 'الكاميرا' : 'الصور';
  return switch (error.code) {
    'photo_access_denied' ||
    'camera_access_denied' =>
      'اسمح للتطبيق بالوصول إلى $what من إعدادات الهاتف',
    'camera_access_restricted' ||
    'photo_access_restricted' =>
      'الوصول إلى $what مقيّد على هذا الهاتف',
    _ => 'تعذّر فتح $what',
  };
}
