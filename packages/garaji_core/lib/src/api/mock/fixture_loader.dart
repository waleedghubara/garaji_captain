import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;

abstract class FixtureLoader {
  const FixtureLoader();

  Future<String> loadString(String path);

  Future<Map<String, dynamic>> loadJson(String path) async {
    final raw = await loadString(path);
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic>
        ? decoded
        : <String, dynamic>{'data': decoded};
  }
}

class BundleFixtureLoader extends FixtureLoader {
  const BundleFixtureLoader();

  @override
  Future<String> loadString(String path) =>
      rootBundle.loadString('packages/garaji_core/fixtures/$path');
}

class MemoryFixtureLoader extends FixtureLoader {
  const MemoryFixtureLoader(this.files);

  final Map<String, String> files;

  @override
  Future<String> loadString(String path) async {
    final value = files[path];
    if (value == null) {
      throw StateError('fixture غير موجود: $path');
    }
    return value;
  }
}

class DirectoryFixtureLoader extends FixtureLoader {
  const DirectoryFixtureLoader({this.root = 'fixtures'});

  final String root;

  @override
  Future<String> loadString(String path) =>
      File('$root/$path').readAsString();
}
