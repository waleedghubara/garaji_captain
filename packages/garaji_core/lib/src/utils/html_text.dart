class HtmlText {
  const HtmlText._();

  static const String _attrs = '''[^<>"']*(?:"[^"<]*"[^<>"']*|'[^'<]*'[^<>"']*)*''';

  static final RegExp _comment = RegExp(r'<!--.*?-->', dotAll: true);
  static final RegExp _scriptOrStyle = RegExp(
    r'<(script|style)\b[^>]*>.*?</\1\s*>',
    caseSensitive: false,
    dotAll: true,
  );
  static final RegExp _blockClose = RegExp(
    r'</(p|div|section|main|article|header|footer|h[1-6]|li|ul|ol|tr|table|blockquote)\s*>',
    caseSensitive: false,
  );
  static final RegExp _cellClose = RegExp(r'</t[dh]\s*>', caseSensitive: false);
  static final RegExp _lineBreak =
      RegExp('<br\\b$_attrs>', caseSensitive: false);
  static final RegExp _headingOpen =
      RegExp('<h[1-6]\\b$_attrs>', caseSensitive: false);
  static final RegExp _listOpen =
      RegExp('<[uo]l\\b$_attrs>', caseSensitive: false);
  static final RegExp _listItemOpen =
      RegExp('<li\\b$_attrs>', caseSensitive: false);

  static final RegExp _innermostList = RegExp(
    '<(ul|ol)\\b$_attrs>((?:(?!<[uo]l\\b).)*?)</\\1\\s*>',
    caseSensitive: false,
    dotAll: true,
  );

  static final RegExp _anyTag = RegExp('<$_attrs>');
  static final RegExp _manyBlankLines = RegExp(r'\n{3,}');
  static final RegExp _blankBeforeBullet = RegExp(r'\n{2,}(?=(• |\d+\. ))');
  static final RegExp _trailingSpaces = RegExp(r'[ \t]+\n');

  static final RegExp _entity = RegExp(r'&(#[xX]?[0-9a-fA-F]+|[a-zA-Z]+);');

  static const int _maxCodePoint = 0x10FFFF;

  static const Map<String, String> _namedEntities = {
    'nbsp': ' ',
    'amp': '&',
    'lt': '<',
    'gt': '>',
    'quot': '"',
    'apos': "'",
    'laquo': '«',
    'raquo': '»',
    'hellip': '…',
    'ndash': '–',
    'mdash': '—',
  };

  static String toPlain(String html) {
    if (html.trim().isEmpty) return '';

    var text = html.replaceAll(_comment, '');
    text = text.replaceAll(_scriptOrStyle, '');
    text = text.replaceAll(_lineBreak, '\n');
    text = _resolveLists(text);
    text = text.replaceAll(_listOpen, '\n');
    text = text.replaceAll(_listItemOpen, '• ');
    text = text.replaceAll(_headingOpen, '\n\n');
    text = text.replaceAll(_blockClose, '\n');
    text = text.replaceAll(_cellClose, ' ');
    text = text.replaceAll(_anyTag, '');
    text = _decodeEntities(text);

    final lines = text.split('\n').map((line) => line.trim());
    text = lines.join('\n');
    text = text.replaceAll(_trailingSpaces, '\n');
    text = text.replaceAll(_manyBlankLines, '\n\n');
    text = text.replaceAll(_blankBeforeBullet, '\n');
    return text.trim();
  }

  static String _resolveLists(String input) {
    var text = input;
    while (true) {
      final next = text.replaceAllMapped(_innermostList, (match) {
        final ordered = match.group(1)!.toLowerCase() == 'ol';
        var number = 0;
        final items = match.group(2)!.replaceAllMapped(
          _listItemOpen,
          (_) => ordered ? '${++number}. ' : '• ',
        );
        return '\n$items\n';
      });
      if (next == text) return text;
      text = next;
    }
  }

  static String _decodeEntities(String input) {
    return input.replaceAllMapped(_entity, (match) {
      final raw = match.group(1)!;
      if (!raw.startsWith('#')) {
        return _namedEntities[raw] ?? match.group(0)!;
      }
      final digits = raw.substring(1);
      final code = digits.startsWith('x') || digits.startsWith('X')
          ? int.tryParse(digits.substring(1), radix: 16)
          : int.tryParse(digits);
      if (code == null ||
          code < 0 ||
          code > _maxCodePoint ||
          (code >= 0xD800 && code <= 0xDFFF)) {
        return match.group(0)!;
      }
      return String.fromCharCode(code);
    });
  }
}
