// Dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easychinese_app/presentation/providers/settings_state.dart';
import 'package:easychinese_app/data/models/settings/settings.dart';

class FakeSettingsSharedPref {
  Settings? _settings;

  Future<void> saveSettings(Settings settings) async {
    _settings = settings;
  }

  Settings? getSettings() {
    return _settings;
  }
}

void main() {
  group('SettingsNotifier', () {
    late ProviderContainer container;
    late FakeSettingsSharedPref fakePref;

    setUp(() {
      fakePref = FakeSettingsSharedPref();
      container = ProviderContainer(
        overrides: [
          settingsProvider.overrideWith(
            (ref) => SettingsNotifier(settingsSharedPref: fakePref),
          ),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Initial state is default Settings', () {
      final settings = container.read(settingsProvider);
      expect(settings, const Settings());
    });

    test('updateLanguage updates the language', () async {
      final notifier = container.read(settingsProvider.notifier);
      await notifier.updateLanguage('vi');
      final settings = container.read(settingsProvider);
      expect(settings.language, 'vi');
    });

    test('updateAudioSpeed updates the audio speed', () async {
      final notifier = container.read(settingsProvider.notifier);
      await notifier.updateAudioSpeed(1.5);
      final settings = container.read(settingsProvider);
      expect(settings.audioSpeed, 1.5);
    });

    test('resetToDefaults resets all settings', () async {
      final notifier = container.read(settingsProvider.notifier);
      await notifier.updateLanguage('vi');
      await notifier.updateAudioSpeed(1.5);
      await notifier.resetToDefaults();
      final settings = container.read(settingsProvider);
      expect(settings, const Settings());
    });
  });
}
