// File: lib/core/utils/helpers.dart

String ensureLeadingSlash(String value) {
  if (value.startsWith('/')) {
    return value;
  }
  return '/$value';
}
