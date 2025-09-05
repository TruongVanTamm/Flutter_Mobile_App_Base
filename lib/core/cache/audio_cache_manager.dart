import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:path_provider/path_provider.dart';

abstract class AudioCacheManager {
  // Source Management
  Future<String> getAudioPath(String audioId);
  Future<void> cacheAudio(String audioId, String sourceUrl);
  Future<bool> isAudioCached(String audioId);

  // Cache Management
  Future<void> clearCache();
  Future<int> getCacheSize();
}

enum MyAudioSource { local, remote, cached }

class CustomAudioCacheManager extends CacheManager {
  static const key = 'customAudioCache';

  CustomAudioCacheManager()
    : super(
        Config(
          key,
          maxNrOfCacheObjects: 5000,
          stalePeriod: const Duration(days: 7),
        ),
      );
}

class FileAudioCacheManager implements AudioCacheManager {
  final CacheManager _cacheManager;

  FileAudioCacheManager({CacheManager? cacheManager})
    : _cacheManager = CustomAudioCacheManager();

  @override
  Future<bool> isAudioCached(String audioId) async {
    final fileInfo = await _cacheManager.getFileFromCache(audioId);
    return fileInfo != null;
  }

  @override
  Future<String> getAudioPath(String audioId) async {
    final fileInfo = await _cacheManager.getFileFromCache(audioId);
    if (fileInfo == null) {
      throw Exception("Audio not cached: $audioId");
    }
    return fileInfo.file.path;
  }

  @override
  Future<void> cacheAudio(String audioId, String sourceUrl) async {
    await _cacheManager.downloadFile(sourceUrl, key: audioId, force: true);
  }

  @override
  Future<void> clearCache() async {
    await _cacheManager.emptyCache();
  }

  @override
  Future<int> getCacheSize() async {
    try {
      final directory = await getTemporaryDirectory();
      int size = 0;

      await for (var entity in directory.list(recursive: true)) {
        if (entity is File) {
          size += await entity.length();
        }
      }

      return size;
    } catch (e) {
      debugPrint('Error getting cache size: $e');
      return 0;
    }
  }
}
