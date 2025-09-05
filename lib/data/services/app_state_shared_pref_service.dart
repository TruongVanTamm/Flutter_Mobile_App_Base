import 'package:easychinese_app/core/constants/prefs_key.dart';
import 'package:easychinese_app/data/services/shared_prefs.dart';
import 'package:easychinese_app/data/models/app_state/app_state.dart';
import 'package:flutter/material.dart';

class AppStateSharedPref {
  static final AppStateSharedPref _instance = AppStateSharedPref._();

  factory AppStateSharedPref() {
    return _instance;
  }

  AppStateSharedPref._();

  // Theme storage
  Future<void> saveTheme(ThemeMode theme) async {
    await setPrefString(themeKey, theme.name);
  }

  ThemeMode? getTheme() {
    final themeString = getPrefString(key: themeKey);
    if (themeString == null) return null;

    return ThemeMode.values.firstWhere(
      (theme) => theme.name == themeString,
      orElse: () => ThemeMode.system,
    );
  }

  // Language storage
  Future<void> saveLanguage(AppLanguage language) async {
    await setPrefString(languageKey, language.name);
  }

  AppLanguage? getLanguage() {
    final languageString = getPrefString(key: languageKey);
    if (languageString == null) return null;

    return AppLanguage.values.firstWhere(
      (language) => language.name == languageString,
      orElse: () => AppLanguage.vietnamese,
    );
  }
}
