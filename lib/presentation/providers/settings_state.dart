import 'package:easychinese_app/data/services/settings_shared_pref_service.dart';
import 'package:easychinese_app/data/models/settings/settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsNotifier extends StateNotifier<Settings> {
  final dynamic _settingsSharedPref;

  SettingsNotifier({dynamic settingsSharedPref})
    : _settingsSharedPref = settingsSharedPref ?? SettingsSharedPref(),
      super(const Settings()) {
    _initializeSettings();
  }

  // Initialize settings with storage
  Future<void> _initializeSettings() async {
    try {
      await _loadSettings();
    } catch (e) {
      debugPrint('Error initializing settings: $e');
    }
  }

  // Load settings from persistent storage
  Future<void> _loadSettings() async {
    try {
      final savedSettings = _settingsSharedPref.getSettings();
      if (savedSettings != null) {
        state = savedSettings;
      }
    } catch (e) {
      debugPrint('Error loading settings: $e');
    }
  }

  // Save settings to persistent storage
  Future<void> _saveSettings() async {
    try {
      await _settingsSharedPref.saveSettings(state);
    } catch (e) {
      debugPrint('Error saving settings: $e');
    }
  }

  // Language settings
  Future<void> updateLanguage(String language) async {
    state = state.copyWith(language: language);
    await _saveSettings();
  }

  // Audio settings
  Future<void> updateAudioSpeed(double speed) async {
    state = state.copyWith(audioSpeed: speed);
    await _saveSettings();
  }

  // Reset all settings to default
  Future<void> resetToDefaults() async {
    state = const Settings();
    await _saveSettings();
  }
}

// Provider instance
final settingsProvider = StateNotifierProvider<SettingsNotifier, Settings>(
  (ref) => SettingsNotifier(),
);

// Derived providers for specific settings
final audioSpeedProvider = Provider<double>((ref) {
  return ref.watch(settingsProvider.select((settings) => settings.audioSpeed));
});

final languageProvider = Provider<String>((ref) {
  return ref.watch(settingsProvider.select((settings) => settings.language));
});
