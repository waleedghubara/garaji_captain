import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';

class MultipartBuilder {
  MultipartBuilder();

  final Map<String, dynamic> _fields = {};
  final Map<String, MultipartFile> _files = {};

  MultipartBuilder field(String name, Object? value) {
    if (value == null) return this;
    _fields[name] = value is String ? value : '$value';
    return this;
  }

  MultipartBuilder fields(Map<String, Object?> values) {
    values.forEach(field);
    return this;
  }

  MultipartBuilder file(String name, String? path) {
    if (path == null || path.isEmpty) return this;
    final filename = path.split(Platform.pathSeparator).last;
    _files[name] = MultipartFile.fromFileSync(
      path,
      filename: filename,
      contentType: _mediaTypeFor(filename),
    );
    return this;
  }

  MultipartBuilder bytes(String name, List<int> data, String filename) {
    _files[name] = MultipartFile.fromBytes(
      data,
      filename: filename,
      contentType: _mediaTypeFor(filename),
    );
    return this;
  }

  FormData build() => FormData.fromMap({..._fields, ..._files});

  static MediaType? _mediaTypeFor(String filename) {
    final ext = filename.toLowerCase().split('.').last;
    return switch (ext) {
      'jpg' || 'jpeg' => MediaType('image', 'jpeg'),
      'png' => MediaType('image', 'png'),
      'webp' => MediaType('image', 'webp'),
      'pdf' => MediaType('application', 'pdf'),
      _ => null,
    };
  }
}
