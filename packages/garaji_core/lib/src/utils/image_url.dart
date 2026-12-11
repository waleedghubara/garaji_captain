class ImageUrl {
  const ImageUrl._();

  static String resolve(String? path, {required String uploadsBaseUrl}) {
    final value = path?.trim() ?? '';
    if (value.isEmpty) return '';
    if (value.startsWith('http://') || value.startsWith('https://')) {
      return value;
    }
    final base = uploadsBaseUrl.endsWith('/')
        ? uploadsBaseUrl
        : '$uploadsBaseUrl/';
    if (value.startsWith('uploads/')) return '$base$value';
    if (value.startsWith('/')) return '$base${value.substring(1)}';
    return '${base}uploads/$value';
  }
}
