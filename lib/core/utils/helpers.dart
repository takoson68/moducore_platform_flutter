String ensureLeadingSlash(String value) {
  if (value.startsWith('/')) {
    return value;
  }
  return '/$value';
}
