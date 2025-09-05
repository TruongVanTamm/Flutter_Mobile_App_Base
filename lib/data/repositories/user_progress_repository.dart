import 'package:easychinese_app/data/services/hive_service.dart';
import 'package:easychinese_app/data/models/user_progress/user_progress.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class UserProgressRepository {
  final HiveStorageService<UserProgress> _storage;

  UserProgressRepository(this._storage);

  factory UserProgressRepository.create() {
    final box = Hive.box<UserProgress>('user_progress');
    return UserProgressRepository(HiveStorageService.create(box));
  }

  UserProgress? updateProgress(String lessonId, UserProgress p) {
    _validateBeforeSave(p);
    try {
      _storage.store(lessonId, p);
      return getProgress(lessonId);
    } catch (e, st) {
      // logging & graceful degradation
      debugPrint('Failed to save progress: $e\n$st');
      rethrow;
    }
  }

  UserProgress? getProgress(String lessonId) {
    try {
      final p = _storage.retrieve(lessonId);
      if (p != null) _validateAfterRead(p);
      return p;
    } catch (e) {
      debugPrint('Failed to read progress: $e');
      return null; // degrade: trả về null thay vì crash
    }
  }

  void _validateBeforeSave(UserProgress p) {
    if (p.score < 0 || p.score > 10000) {
      throw ArgumentError('score out of bounds');
    }
    if (p.lessonId.isEmpty) {
      throw ArgumentError('lessonId empty');
    }
  }

  void _validateAfterRead(UserProgress p) {
    // ví dụ: ensure non-null fields, truncate weird scores, etc.
  }
}
