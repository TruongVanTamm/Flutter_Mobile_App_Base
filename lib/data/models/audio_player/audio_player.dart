import 'package:freezed_annotation/freezed_annotation.dart';

part 'audio_player.freezed.dart';

@freezed
class AudioPlayerState with _$AudioPlayerState {
  const factory AudioPlayerState({
    @Default(AudioStatus.stopped) AudioStatus status,
    @Default(0.0) double position,
    @Default(0.0) double duration,
    @Default(1.0) double speed,
    @Default(1.0) double volume,
    String? currentAudioId,
    String? currentAudioUrl,
    @Default(false) bool isLooping,
    String? errorMessage,
  }) = _AudioPlayerState;
}

enum AudioStatus { stopped, playing, paused, loading, error }
