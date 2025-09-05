// This is a test file for the AppStateProvider.
// Add your test cases here to ensure the AppStateProvider works as expected.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:easychinese_app/data/models/app_state/app_state.dart';
import 'package:easychinese_app/presentation/providers/app_state.dart';
import 'package:easychinese_app/data/services/shared_prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await SharedPrefs.init();
  });
  group('AppStateProvider Tests', () {
    test('Initial state is correct', () {
      final notifier = AppStateNotifier();
      final state = notifier.state;
      expect(state.isLoading, false);
      expect(state.isInitialized, false);
      expect(state.error, isNull);
      expect(state.theme, ThemeMode.dark);
      expect(state.language, AppLanguage.vietnamese);
    });

    test('State updates correctly', () async {
      final notifier = AppStateNotifier();

      // Update theme
      await notifier.setTheme(ThemeMode.light);
      expect(notifier.state.theme, ThemeMode.light);

      // Update language
      await notifier.setLanguage(AppLanguage.english);
      expect(notifier.state.language, AppLanguage.english);

      // Set loading
      notifier.setLoading(true);
      expect(notifier.state.isLoading, true);

      // Set error
      notifier.setError('error');
      expect(notifier.state.error, 'error');

      // Clear error
      notifier.clearError();
      expect(notifier.state.error, isNull);
    });
  });
}
