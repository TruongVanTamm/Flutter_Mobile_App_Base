import 'package:easychinese_app/data/services/app_state_shared_pref_service.dart';
import 'package:easychinese_app/data/models/app_state/app_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppStateNotifier extends StateNotifier<AppState> {
  final _appStateSharedPref = AppStateSharedPref();
  AppStateNotifier() : super(const AppState()) {
    initialize();
  }
  // App initialization
  Future<void> initialize() async {
    state = state.copyWith(isLoading: true);

    try {
      await _loadAppStateSaved();
      state = state.copyWith(isLoading: false, isInitialized: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  // Load saved settings from storage
  Future<void> _loadAppStateSaved() async {
    final savedTheme = _appStateSharedPref.getTheme();
    final savedLanguage = _appStateSharedPref.getLanguage();

    state = state.copyWith(
      theme: savedTheme ?? ThemeMode.light,
      language: savedLanguage ?? AppLanguage.vietnamese,
    );
  }

  Future<void> toggleTheme() async {
    final newThemeMode =
        state.theme == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    setTheme(newThemeMode);
  }

  // Theme management
  Future<void> setTheme(ThemeMode theme) async {
    state = state.copyWith(theme: theme);

    // Save to persistent storage
    try {
      await _appStateSharedPref.saveTheme(theme);
    } catch (e) {
      // Handle storage error but don't revert state
      if (kDebugMode) {
        print('Error saving theme: $e');
      }
    }
  }

  // Language management
  Future<void> setLanguage(AppLanguage language) async {
    state = state.copyWith(language: language);

    // Save to persistent storage
    try {
      await _appStateSharedPref.saveLanguage(language);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving language: $e');
      }
    }
  }

  // Loading state management
  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  // Error management
  void setError(String? error) {
    state = state.copyWith(error: error);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Provider instances
final appStateProvider = StateNotifierProvider<AppStateNotifier, AppState>(
  (ref) => AppStateNotifier(),
);

// Derived providers for specific UI needs
final isAppLoadingProvider = Provider<bool>((ref) {
  return ref.watch(appStateProvider.select((state) => state.isLoading));
});

final appThemeModeProvider = Provider<ThemeMode>((ref) {
  return ref.watch(appStateProvider.select((state) => state.theme));
});

final appLanguageProvider = Provider<AppLanguage>((ref) {
  return ref.watch(appStateProvider.select((state) => state.language));
});

final appErrorProvider = Provider<String?>((ref) {
  return ref.watch(appStateProvider.select((state) => state.error));
});
