import 'dart:async';

import 'package:easychinese_app/core/cache/audio_cache_manager.dart';
import 'package:easychinese_app/core/services/network_status_service.dart';

class AudioSourceStrategy {
  final AudioCacheManager cacheManager;
  final NetworkStatusService networkStatusService;

  AudioSourceStrategy(this.cacheManager, this.networkStatusService);

  Future<MyAudioSource> determineOptimalSource(
    String audioId,
    String url,
  ) async {
    if (await cacheManager.isAudioCached(audioId)) {
      return MyAudioSource.cached;
    }

    if (networkStatusService.isOnline) {
      return MyAudioSource.remote;
    }

    return MyAudioSource
        .local; // fallback (có thể báo lỗi nếu không có file offline)
  }
}
