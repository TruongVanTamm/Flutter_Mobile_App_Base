// ignore_for_file: prefer_const_constructors
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easychinese_app/presentation/providers/user_progress_state.dart';
import 'package:easychinese_app/data/models/user_progress/user_progress.dart';
import 'package:easychinese_app/data/repositories/user_progress_repository.dart';

class MockUserProgressRepository implements UserProgressRepository {
  final Map<String, UserProgress> _store = {};

  @override
  UserProgress? getProgress(String lessonId) => _store[lessonId];

  @override
  UserProgress updateProgress(String lessonId, UserProgress p) {
    _store[lessonId] = p;
    return p;
  }

  // Implement other methods if needed
  static UserProgressRepository create() => MockUserProgressRepository();
}

void main() {
  late ProviderContainer container;
  late MockUserProgressRepository mockRepo;

  setUp(() {
    mockRepo = MockUserProgressRepository();
    container = ProviderContainer(
      overrides: [userProgressStorageProvider.overrideWithValue(mockRepo)],
    );
  });

  tearDown(() {
    container.dispose();
  });

  test('Initial state is null', () {
    final state = container.read(userProgressHiveProvider);
    expect(state, null);
  });

  test('getLesson updates state with progress', () {
    final notifier = container.read(userProgressHiveProvider.notifier);
    final progress = UserProgress(
      lessonId: 'lesson1',
      score: 100,
      secondsSpent: 60,
      updatedAt: DateTime(2025, 8, 29),
    );
    mockRepo.updateProgress('lesson1', progress);

    notifier.getLesson('lesson1');
    expect(container.read(userProgressHiveProvider), progress);
  });

  test('updateLesson updates state and repository', () {
    final notifier = container.read(userProgressHiveProvider.notifier);
    final progress = UserProgress(
      lessonId: 'lesson2',
      score: 80,
      secondsSpent: 45,
      updatedAt: DateTime(2025, 8, 29, 12, 0, 0),
    );

    notifier.updateLesson('lesson2', progress);
    expect(container.read(userProgressHiveProvider), progress);
    expect(mockRepo.getProgress('lesson2'), progress);
  });
}
