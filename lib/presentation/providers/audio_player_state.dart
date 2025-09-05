import 'package:easychinese_app/core/cache/audio_cache_manager.dart';
import 'package:easychinese_app/core/cache/audio_source_strategy.dart';
import 'package:easychinese_app/core/services/audio_service.dart';
import 'package:easychinese_app/core/services/network_status_service.dart';
import 'package:easychinese_app/core/utils/common.dart';
import 'package:easychinese_app/data/models/audio_player/audio_player.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioStateNotifier extends StateNotifier<AudioPlayerState> {
  final AudioPlayerService _audioService;

  AudioStateNotifier(this._audioService) : super(const AudioPlayerState()) {
    _bindAudioEvents();
  }

  void _bindAudioEvents() {
    _audioService.onStatusChanged.listen((status) {
      state = state.copyWith(status: status);
    });

    _audioService.onPositionChanged.listen((pos) {
      state = state.copyWith(position: pos.inSeconds.toDouble());
    });

    _audioService.onDurationChanged.listen((dur) {
      state = state.copyWith(duration: dur.inSeconds.toDouble());
    });

    _audioService.onError.listen((err) {
      state = state.copyWith(status: AudioStatus.error, errorMessage: err);
    });
  }

  Future<void> play(String url) async {
    final audioId = shortMd5(url);
    state = state.copyWith(status: AudioStatus.loading);
    await _audioService.play(audioId, url);
    state = state.copyWith(currentAudioId: audioId, currentAudioUrl: url);
  }

  Future<void> pause() => _audioService.pause();

  Future<void> stop() async {
    await _audioService.stop();
    state = const AudioPlayerState();
  }

  Future<void> seek(double pos) =>
      _audioService.seek(Duration(seconds: pos.toInt()));

  Future<void> setSpeed(double speed) async {
    await _audioService.setSpeed(speed);
    state = state.copyWith(speed: speed);
  }

  Future<void> setVolume(double volume) async {
    await _audioService.setVolume(volume);
    state = state.copyWith(volume: volume);
  }

  Future<void> toggleLooping() async {
    final looping = !state.isLooping;
    await _audioService.setLooping(looping);
    state = state.copyWith(isLooping: looping);
  }
}

final audioCacheManagerProvider = Provider<AudioCacheManager>(
  (ref) => FileAudioCacheManager(),
);

final audioServiceProvider = Provider<AudioPlayerService>((ref) {
  final cacheManager = ref.read(audioCacheManagerProvider);
  final strategy = AudioSourceStrategy(cacheManager, NetworkStatusService());
  return AudioPlayerService(strategy, cacheManager);
});

final audioStateProvider =
    StateNotifierProvider<AudioStateNotifier, AudioPlayerState>((ref) {
      return AudioStateNotifier(ref.read(audioServiceProvider));
    });
