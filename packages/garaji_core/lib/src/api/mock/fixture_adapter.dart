import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../l10n/formats/dates.dart';
import 'fixture_loader.dart';
import 'fixture_router.dart';

class FixtureAdapter implements HttpClientAdapter {
  FixtureAdapter({
    required this.router,
    required this.loader,
    this.scenario = '',
    this.delay = Duration.zero,
    this.preHandler,
  });

  static Future<FixtureAdapter> create({
    FixtureLoader loader = const BundleFixtureLoader(),
    String scenario = '',
    Duration delay = Duration.zero,
    MockPreHandler? preHandler,
  }) async {
    final router = await FixtureRouter.load(loader);
    return FixtureAdapter(
      router: router,
      loader: loader,
      scenario: scenario,
      delay: delay,
      preHandler: preHandler,
    );
  }

  final FixtureRouter router;
  final FixtureLoader loader;
  final String scenario;
  final Duration delay;

  final MockPreHandler? preHandler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);

    final method = options.method.toUpperCase();
    final path = options.path;

    final handled = await preHandler?.call(method, path, options);
    if (handled != null) return _toResponseBody(handled.body, handled.status);

    final assetPath = router.resolve(
      method,
      path,
      scenario: scenario,
      query: options.uri.queryParameters,
    );
    if (assetPath == null) {
      return _toResponseBody(
        _envelope(
          success: false,
          message: 'لا يوجد fixture لـ $method $path',
          errorCode: 'NOT_FOUND',
        ),
        404,
      );
    }

    final fixture = await loader.loadJson(assetPath);
    final status = (fixture['_status'] as num?)?.toInt() ??
        (method == 'POST' ? 201 : 200);
    final body = Map<String, dynamic>.from(fixture)..remove('_status');
    return _toResponseBody(_freshenClock(body), status);
  }

  @override
  void close({bool force = false}) {}

  static Map<String, dynamic> _freshenClock(Map<String, dynamic> body) {
    final now = DateTime.now().toUtc();

    final meta = body['meta'];
    final merged = meta is Map
        ? Map<String, dynamic>.from(meta)
        : <String, dynamic>{};

    final baseline = DateTime.tryParse('${merged['server_time'] ?? ''}');
    merged['server_time'] = GarajiDates.toIsoBaghdad(now);

    if (baseline == null) {
      return {...body, 'meta': merged};
    }

    final shift = now.difference(baseline);
    if (shift.inSeconds.abs() < 1) {
      return {...body, 'meta': merged};
    }

    return {
      for (final entry in body.entries)
        if (entry.key != 'meta') entry.key: _shift(entry.value, shift),
      'meta': merged,
    };
  }

  static Object? _shift(Object? value, Duration shift) {
    if (value is String) {
      if (value.length < 19 || value.length > 35) return value;
      final parsed = DateTime.tryParse(value);
      if (parsed == null) return value;
      if (!value.contains('T') || !value.contains('-')) return value;
      return GarajiDates.toIsoBaghdad(parsed.add(shift));
    }
    if (value is Map) {
      return {
        for (final entry in value.entries)
          entry.key: _shift(entry.value, shift),
      };
    }
    if (value is List) {
      return [for (final item in value) _shift(item, shift)];
    }
    return value;
  }

  static Map<String, dynamic> _envelope({
    required bool success,
    required String message,
    Object? data,
    String? errorCode,
  }) =>
      {
        'success': success,
        'data': data,
        'message': message,
        'error_code': errorCode,
        'meta': {
          'server_time': GarajiDates.toIsoBaghdad(DateTime.now()),
        },
      };

  static ResponseBody _toResponseBody(Map<String, dynamic> body, int status) {
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

class MockResponse {
  const MockResponse(this.body, {this.status = 200});

  final Map<String, dynamic> body;
  final int status;
}

typedef MockPreHandler = Future<MockResponse?> Function(
  String method,
  String path,
  RequestOptions options,
);
