extension StringExtension on String {
  bool get toBool {
    if (toLowerCase() == 'true' || this == '1') {
      return true;
    }

    return false;
  }

  /// from 'foo' to 'Foo'
  String get capitalized => this[0].toUpperCase() + substring(1);
}
