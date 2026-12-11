import 'fixture_loader.dart';

class FixtureRouter {
  FixtureRouter._(this._routes, this._scenarios);

  static Future<FixtureRouter> load(
    FixtureLoader loader, {
    String manifestPath = 'manifest.json',
  }) async {
    final manifest = await loader.loadJson(manifestPath);
    final routes = <_RoutePattern, String>{};
    final rawRoutes = manifest['routes'];
    if (rawRoutes is Map) {
      rawRoutes.forEach((key, value) {
        routes[_RoutePattern.parse('$key')] = '$value';
      });
    }

    final scenarios = <String, Map<_RoutePattern, String>>{};
    final rawScenarios = manifest['scenarios'];
    if (rawScenarios is Map) {
      rawScenarios.forEach((name, overrides) {
        if (overrides is! Map) return;
        final map = <_RoutePattern, String>{};
        overrides.forEach((key, value) {
          map[_RoutePattern.parse('$key')] = '$value';
        });
        scenarios['$name'] = map;
      });
    }
    return FixtureRouter._(routes, scenarios);
  }

  final Map<_RoutePattern, String> _routes;
  final Map<String, Map<_RoutePattern, String>> _scenarios;

  Iterable<String> get routeKeys => _routes.keys.map((p) => p.key);

  String? resolve(
    String method,
    String path, {
    String scenario = '',
    Map<String, String> query = const {},
  }) {
    final normalized = _normalize(path);
    final upper = method.toUpperCase();
    final merged = {..._queryOf(path), ...query};

    if (scenario.isNotEmpty) {
      final overrides = _scenarios[scenario];
      if (overrides != null) {
        final hit = _match(overrides, upper, normalized, merged);
        if (hit != null) return hit;
      }
    }
    return _match(_routes, upper, normalized, merged);
  }

  static String? _match(
    Map<_RoutePattern, String> table,
    String method,
    String path,
    Map<String, String> query,
  ) {
    String? best;
    var bestScore = -1;
    for (final entry in table.entries) {
      if (!entry.key.matches(method, path, query)) continue;
      final score = entry.key.specificity;
      if (score > bestScore) {
        best = entry.value;
        bestScore = score;
      }
    }
    return best;
  }

  static String _normalize(String path) {
    var value = path.split('?').first;
    if (!value.startsWith('/')) value = '/$value';
    if (value.length > 1 && value.endsWith('/')) {
      value = value.substring(0, value.length - 1);
    }
    return value;
  }

  static Map<String, String> _queryOf(String path) {
    final index = path.indexOf('?');
    if (index < 0) return const {};
    return Uri.splitQueryString(path.substring(index + 1));
  }
}

class _RoutePattern {
  _RoutePattern(this.key, this.method, this.segments, this.query);

  factory _RoutePattern.parse(String key) {
    final parts = key.trim().split(RegExp(r'\s+'));
    final method = parts.first.toUpperCase();
    final target = parts.length > 1 ? parts[1] : '/';
    final questionMark = target.indexOf('?');
    final path = questionMark < 0 ? target : target.substring(0, questionMark);
    final query = questionMark < 0
        ? const <String, String>{}
        : Uri.splitQueryString(target.substring(questionMark + 1));
    final segments = path
        .split('/')
        .where((s) => s.isNotEmpty)
        .toList(growable: false);
    return _RoutePattern(key, method, segments, query);
  }

  final String key;
  final String method;
  final List<String> segments;

  final Map<String, String> query;

  bool get hasParams =>
      segments.any((s) => s.startsWith('{') && s.endsWith('}'));

  int get specificity => (query.isNotEmpty ? 2 : 0) + (hasParams ? 0 : 1);

  bool matches(String method, String path, Map<String, String> query) {
    if (this.method != method) return false;
    final parts =
        path.split('/').where((s) => s.isNotEmpty).toList(growable: false);
    if (parts.length != segments.length) return false;
    for (var i = 0; i < segments.length; i++) {
      final segment = segments[i];
      if (segment.startsWith('{') && segment.endsWith('}')) continue;
      if (segment != parts[i]) return false;
    }
    for (final entry in this.query.entries) {
      if (query[entry.key] != entry.value) return false;
    }
    return true;
  }

  @override
  bool operator ==(Object other) =>
      other is _RoutePattern && other.key == key;

  @override
  int get hashCode => key.hashCode;
}
