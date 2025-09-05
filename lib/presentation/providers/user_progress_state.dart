// StreamProvider -> UI tự refresh khi box thay đổi
import 'package:easychinese_app/data/models/user_progress/user_progress.dart';
import 'package:easychinese_app/data/repositories/user_progress_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userProgressStorageProvider = Provider<UserProgressRepository>((ref) {
  return UserProgressRepository.create();
});

class UserProgressHive extends StateNotifier<UserProgress?> {
  UserProgressHive(this.ref) : super(null) {
    repo = ref.read(userProgressStorageProvider);
  }
  late UserProgressRepository? repo;
  final Ref ref;

  void getLesson(String lessonId) {
    state = repo!.getProgress(lessonId);
  }

  void updateLesson(String lessonId, UserProgress p) async {
    try {
      state = repo!.updateProgress(lessonId, p);
    } catch (e) {
      debugPrint('Error saving progress: $e');
    }
  }
}

final userProgressHiveProvider =
    StateNotifierProvider<UserProgressHive, UserProgress?>(
      (ref) => UserProgressHive(ref),
    );
