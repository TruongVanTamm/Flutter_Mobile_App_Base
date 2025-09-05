import 'dart:async';
import 'package:audio_session/audio_session.dart';
import 'package:easychinese_app/core/cache/audio_cache_manager.dart';
import 'package:easychinese_app/core/cache/audio_source_strategy.dart';
import 'package:easychinese_app/core/utils/snackbar.dart';
import 'package:easychinese_app/data/models/audio_player/audio_player.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio/just_audio.dart' as ja;

abstract class AudioServiceAbs {
  // Playback control
  Future<void> play(String audioId, String url);
  Future<void> pause();
  Future<void> stop();
  Future<void> seek(Duration position);
  Future<void> setSpeed(double speed);
  Future<void> setVolume(double volume);
  Future<void> setLooping(bool looping);

  // Reactive streams
  AudioStatus get currentStatus;
  Stream<AudioStatus> get onStatusChanged;
  Stream<Duration> get onPositionChanged;
  Stream<Duration> get onDurationChanged;
  Stream<String> get onError;
}

class AudioPlayerService implements AudioServiceAbs {
  static late AudioSession audioSession;

  static final AudioPlayer audioPlayerHasPlayback = ja.AudioPlayer();

  final _statusController = StreamController<AudioStatus>.broadcast();
  final _errorController = StreamController<String>.broadcast();

  final AudioSourceStrategy sourceStrategy;

  final AudioCacheManager cacheManager;

  late String _currentPath = '';

  AudioPlayerService(this.sourceStrategy, this.cacheManager) {
    audioPlayerHasPlayback.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        _statusController.add(AudioStatus.stopped);
      } else if (state.processingState == ProcessingState.ready &&
          state.playing) {
        _statusController.add(AudioStatus.playing);
      } else if (!state.playing) {
        _statusController.add(AudioStatus.paused);
      }
    });

    audioPlayerHasPlayback.playbackEventStream.listen(
      (_) {},
      onError: (Object e, StackTrace _) {
        _errorController.add(e.toString());
      },
    );
  }

  static Future<void> init() async {
    try {
      audioSession = await AudioSession.instance;
      await _configureAudioSession();
    } catch (e) {
      _handleError('Failed to initialize audio players: $e');
    }
  }

  static Future<void> _configureAudioSession() async {
    await audioSession.configure(
      const AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playback,
        avAudioSessionCategoryOptions:
            AVAudioSessionCategoryOptions.interruptSpokenAudioAndMixWithOthers,
        avAudioSessionMode: AVAudioSessionMode.spokenAudio,
        avAudioSessionRouteSharingPolicy:
            AVAudioSessionRouteSharingPolicy.defaultPolicy,
        avAudioSessionSetActiveOptions: AVAudioSessionSetActiveOptions.none,
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.speech,
          flags: AndroidAudioFlags.none,
          usage: AndroidAudioUsage.alarm,
        ),
        androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransient,
        androidWillPauseWhenDucked: true,
      ),
    );
  }

  static Future<void> resetResultPlayer(AudioPlayer player) async {
    try {
      await player.stop();
      await player.seek(const Duration(seconds: 0));
    } catch (e) {
      debugPrint('Failed to reset player: $e');
    }
  }

  @override
  Future<void> play(String audioId, String url) async {
    if (_currentPath == url && currentStatus == AudioStatus.paused) {
      await audioPlayerHasPlayback.play();
      return;
    }
    _currentPath = url;
    try {
      if (url.startsWith("assets/")) {
        await audioPlayerHasPlayback.setAsset(url);
      } else {
        final src = await sourceStrategy.determineOptimalSource(audioId, url);
        String pathOrUrl;
        if (src == MyAudioSource.cached) {
          pathOrUrl = await cacheManager.getAudioPath(audioId);
          await audioPlayerHasPlayback.setAudioSource(
            AudioSource.file(pathOrUrl),
          );
        } else if (src == MyAudioSource.remote) {
          pathOrUrl = url;
          unawaited(
            cacheManager.cacheAudio(audioId, url).then((_) {
              switchSource(audioId, url, MyAudioSource.cached);
            }),
          );
          await audioPlayerHasPlayback.setUrl(pathOrUrl);
        } else {
          errorSnackbar(
            'Lỗi phát âm thanh',
            'Không thể phát âm thanh do không có kết nối mạng và không có file lưu trữ cục bộ.',
          );
        }
      }
      await audioPlayerHasPlayback.play();
    } catch (e) {
      _errorController.add(e.toString());
    }
  }

  // Future<void> playCorrect() async {
  //   try {
  //     if (audioPlayerHasPlayback.playing) {
  //       await audioPlayerHasPlayback.stop();
  //     }
  //     await seek(const Duration(seconds: 0));
  //     await play("assets/audios/correct.mp3");
  //   } catch (e) {
  //     _handleError('Failed to play correct sound: $e');
  //   }
  // }

  // Future<void> playWrong() async {
  //   try {
  //     if (audioPlayerHasPlayback.playing) {
  //       await audioPlayerHasPlayback.stop();
  //     }
  //     await seek(const Duration(seconds: 0));
  //     await play("assets/audios/wrong.mp3");
  //   } catch (e) {
  //     _handleError('Failed to play wrong sound: $e');
  //   }
  // }

  @override
  Future<void> pause() async {
    await audioPlayerHasPlayback.pause();
  }

  @override
  Future<void> setSpeed(double speed) async {
    await audioPlayerHasPlayback.setSpeed(speed);
  }

  @override
  Future<void> seek(Duration position) async {
    await audioPlayerHasPlayback.seek(position);
  }

  @override
  Future<void> stop() async {
    await audioPlayerHasPlayback.stop();
  }

  @override
  Future<void> setVolume(double volume) async {
    await audioPlayerHasPlayback.setVolume(volume);
  }

  @override
  Future<void> setLooping(bool looping) async {
    await audioPlayerHasPlayback.setLoopMode(
      looping ? LoopMode.all : LoopMode.off,
    );
  }

  @override
  Stream<AudioStatus> get onStatusChanged => _statusController.stream;

  @override
  Stream<Duration> get onPositionChanged =>
      audioPlayerHasPlayback.positionStream.asBroadcastStream();

  @override
  Stream<Duration> get onDurationChanged =>
      audioPlayerHasPlayback.durationStream.map((d) => d ?? Duration.zero);

  @override
  Stream<String> get onError => _errorController.stream;

  AudioStatus _convertToAudioStatus(PlayerState state) {
    if (state.playing) {
      return AudioStatus.playing;
    } else if (state.processingState == ProcessingState.completed) {
      return AudioStatus.stopped;
    } else {
      return AudioStatus.paused;
    }
  }

  Future<void> switchSource(
    String audioId,
    String url,
    MyAudioSource newSource,
  ) async {
    final wasPlaying = currentStatus == AudioStatus.playing;
    await pause();

    final path = await _getAudioPathForSource(audioId, url, newSource);

    await setSource(path, newSource);

    if (wasPlaying) {
      await play(audioId, path);
    }
  }

  Future<String> _getAudioPathForSource(
    String audioId,
    String url,
    MyAudioSource source,
  ) async {
    switch (source) {
      case MyAudioSource.cached:
        return await cacheManager.getAudioPath(audioId);
      case MyAudioSource.remote:
        return url;
      case MyAudioSource.local:
        return '';
    }
  }

  Future<void> setSource(path, source) async {
    try {
      if (source == MyAudioSource.remote) {
        await audioPlayerHasPlayback.setUrl(path);
      } else if (source == MyAudioSource.cached) {
        await audioPlayerHasPlayback.setAudioSource(AudioSource.file(path));
      }
    } catch (e) {
      _handleError('Failed to play word audio: $e');
    }
  }

  @override
  AudioStatus get currentStatus =>
      _convertToAudioStatus(audioPlayerHasPlayback.playerState);

  static void _handleError(String error) {
    debugPrint(error);
    throw Exception(error);
  }
}
