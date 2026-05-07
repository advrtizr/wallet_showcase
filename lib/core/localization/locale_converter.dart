import 'dart:ui';

// Class keeps converting logic for Locale.
class LocaleConverter {
  LocaleConverter();

  // Converts from Locale to String.
  static String toLanguageTag(Locale locale) {
    return locale.toLanguageTag();
  }

  // Converts from String to Locale.
  static Locale? fromLanguageTag(String? tag) {
    if (tag != null && tag != '') {
      if (tag.contains('-')) {
        var split = tag.split('-');
        return Locale(split[0], split[1]);
      }
      return Locale(tag);
    }
    return null;
  }
}
