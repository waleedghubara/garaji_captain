enum RegistrationFieldType {
  number('number'),

  alphanumeric('alphanumeric'),

  text('text'),
  image('image'),

  date('date'),

  select('select'),

  unknown('unknown');

  const RegistrationFieldType(this.value);

  final String value;

  static RegistrationFieldType parse(Object? raw) {
    for (final type in values) {
      if (type.value == raw) return type;
    }
    return unknown;
  }

  bool get isText => this == number || this == alphanumeric || this == text || this == unknown;
}

class RegistrationField {
  const RegistrationField({
    required this.key,
    required this.label,
    required this.type,
    this.hint,
    this.required = false,
    this.options = const [],
    this.maxLength,
  });

  factory RegistrationField.fromJson(Map<String, dynamic> json) => RegistrationField(
        key: '${json['key'] ?? ''}',
        label: '${json['label'] ?? ''}',
        hint: _nonEmpty(json['hint']),
        type: RegistrationFieldType.parse(json['type']),
        required: json['required'] == true || json['required'] == 1,
        options: [
          for (final option in (json['options'] as List?) ?? const [])
            if ('$option'.trim().isNotEmpty) '$option'.trim(),
        ],
        maxLength: (json['max_length'] as num?)?.toInt(),
      );

  final String key;
  final String label;
  final String? hint;
  final RegistrationFieldType type;
  final bool required;
  final List<String> options;

  final int? maxLength;

  Map<String, dynamic> toJson() => {
        'key': key,
        'label': label,
        'hint': hint,
        'type': type.value,
        'required': required,
        'options': options,
        'max_length': maxLength,
      };

  @override
  String toString() => 'RegistrationField(${toJson()})';

  static String? _nonEmpty(Object? value) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? null : text;
  }
}

abstract final class RegistrationScope {
  static const String captain = 'captain';
  static const String vehicle = 'vehicle';
}
