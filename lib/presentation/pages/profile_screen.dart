import 'package:easy_localization/easy_localization.dart';
import 'package:easychinese_app/generated/locale_keys.g.dart';
import 'package:easychinese_app/presentation/providers/audio_player_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioDemoPage extends ConsumerWidget {
  const AudioDemoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioState = ref.watch(audioStateProvider);
    final audioStateNotifier = ref.watch(audioStateProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: const Text("Audio Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(LocaleKeys.app_subtitle.tr()),
            ElevatedButton(
              onPressed: () {
                if (context.locale.languageCode == 'en') {
                  context.setLocale(const Locale('vi'));
                } else {
                  context.setLocale(const Locale('en'));
                }
              },
              child: const Text("Change Language"),
            ),
            Text("Status: ${audioState.status}"),
            Slider(
              min: 0,
              max: audioState.duration.toDouble(),
              value:
                  audioState.position.clamp(0, audioState.duration).toDouble(),
              onChanged: (value) async {
                await audioStateNotifier.seek(value);
              },
            ),
            Text("Position: ${audioState.position}s / ${audioState.duration}s"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Speed:"),
                DropdownButton<double>(
                  value: audioState.speed,
                  items:
                      [0.5, 1.0, 1.5, 2.0]
                          .map(
                            (s) => DropdownMenuItem(
                              value: s,
                              child: Text("${s}x"),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      audioStateNotifier.setSpeed(value);
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(audioStateProvider.notifier)
                    .play(
                      "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
                    );
              },
              child: const Text("Play 1"),
            ),

            ElevatedButton(
              onPressed: () => ref.read(audioStateProvider.notifier).pause(),
              child: const Text("Pause"),
            ),
            ElevatedButton(
              onPressed: () => ref.read(audioStateProvider.notifier).stop(),
              child: const Text("Stop"),
            ),
          ],
        ),
      ),
    );
  }
}
