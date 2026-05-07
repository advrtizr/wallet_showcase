import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:justpay/core/localization/invalid_key_error.dart';

import 'app_localizations_delegate.dart';

const Map<String, String> locales = const {
  'en-US': 'English',
  'uk-UA': 'Українська',
//  'da-DA': 'Dansk'
};

/// Class represents localization logic.
class AppLocalizations {
  /// Localization delegate.
  static const LocalizationsDelegate<AppLocalizations> delegate =
      AppLocalizationsDelegate();

  /// Locale variable.
  final Locale _locale;

  /// String data from json.
  late Map<String, dynamic> _localizedStrings;

  /// Constructor.
  AppLocalizations(this._locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  /// Method loads json files to decode them.
  Future<bool> load() async {
    String jsonString =
        await rootBundle.loadString('lang/${_locale.toLanguageTag()}.json');
    Map<String, dynamic> jsonMap = json.decode(jsonString);
    _localizedStrings = jsonMap.map((key, value) {
      return MapEntry(key, value);
    });

    return true;
  }

  /// Method retrieves localized string by ist key.
  dynamic translate(String key) {
    try {
      var nestedMap = _getNestedValue(key);
      return nestedMap.toString();
    } on InvalidKeyError {
      return key;
    }
  }

  dynamic _getNestedValue(String keyPath) {
    Map keyMap = keyPath.split('/&/').asMap();
    if (keyMap.length <= 1) {
      throw InvalidKeyError();
    }
    var nestedMap;
    keyMap.forEach((index, key) {
      if (index == 0) {
        nestedMap = _localizedStrings[key];
      } else
        nestedMap = nestedMap[key];
    });
    return nestedMap;
  }

  Locale get currentLocale => _locale;
}
