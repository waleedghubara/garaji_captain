enum CancelKind {
  fullCar('full_car'),
  seats('seats'),
  mail('mail');

  const CancelKind(this.value);
  final String value;
}

enum CancelActor {
  rider('rider'),
  captain('captain');

  const CancelActor(this.value);
  final String value;
}

class CancelRules {
  const CancelRules(this._rules);

  factory CancelRules.fromSettings(Object? raw) {
    final rules = <String, Map<String, Set<String>>>{};
    for (final kind in CancelKind.values) {
      final byActor = raw is Map ? raw[kind.value] : null;
      rules[kind.value] = {
        for (final actor in CancelActor.values)
          actor.value: switch (byActor is Map ? byActor[actor.value] : null) {
            final List<Object?> statuses => statuses.whereType<String>().toSet(),
            _ => defaults._rules[kind.value]![actor.value]!,
          },
      };
    }
    return CancelRules(rules);
  }

  static const CancelRules defaults = CancelRules({
    'full_car': {
      'rider': {'scheduled', 'searching', 'accepted', 'heading_to'},
      'captain': {'accepted', 'heading_to', 'arrived'},
    },
    'seats': {
      'rider': {'scheduled', 'searching', 'waiting_departure', 'heading_to'},
      'captain': {'waiting_departure', 'heading_to', 'arrived'},
    },
    'mail': {
      'rider': {'pending', 'accepted'},
      'captain': {'accepted'},
    },
  });

  final Map<String, Map<String, Set<String>>> _rules;

  bool allows(CancelKind kind, CancelActor actor, String status) =>
      _rules[kind.value]?[actor.value]?.contains(status) ?? false;
}
