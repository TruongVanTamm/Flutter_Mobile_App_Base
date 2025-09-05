import 'dart:convert';

import 'package:easychinese_app/core/constants/prefs_key.dart';
import 'package:easychinese_app/data/services/shared_prefs.dart';
import 'package:easychinese_app/data/models/settings/settings.dart';
import 'package:flutter/material.dart';

class SettingsSharedPref {
  static final SettingsSharedPref _instance = SettingsSharedPref._();

  factory SettingsSharedPref() {
    return _instance;
  }

  SettingsSharedPref._();

  // User settings storage
  Future<void> saveSettings(Settings settings) async {
    try {
      final settingsJson = jsonEncode(settings.toJson());
      await setPrefString(settingsKey, settingsJson);
    } catch (e) {
      debugPrint('Error saving user settings: $e');
    }
  }

  Settings? getSettings() {
    try {
      final settingsString = getPrefString(key: settingsKey);
      if (settingsString == null) return null;

      final settingsJson = jsonDecode(settingsString) as Map<String, dynamic>;
      return Settings.fromJson(settingsJson);
    } catch (e) {
      debugPrint('Error loading user settings: $e');
      return null;
    }
  }
}

// FakeSettingsSharedPref for testing
class FakeSettingsSharedPref extends SettingsSharedPref {
  Settings? _settings;

  FakeSettingsSharedPref() : super._();

  @override
  Future<void> saveSettings(Settings settings) async {
    _settings = settings;
  }

  @override
  Settings? getSettings() {
    return _settings;
  }
}
