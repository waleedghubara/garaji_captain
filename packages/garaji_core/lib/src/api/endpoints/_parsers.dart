library;

Map<String, dynamic> asMap(Object? data) =>
    data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};

List<T> asList<T>(Object? data, T Function(Map<String, dynamic>) parse) {
  if (data is! List) return <T>[];
  return data
      .whereType<Object>()
      .map((e) => parse(asMap(e)))
      .toList(growable: false);
}

void asVoid(Object? _) {}
