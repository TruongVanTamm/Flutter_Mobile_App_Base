// Future<void> migrateV1toV2() async {
//   final boxV1 = await Hive.openBox<UserProgress>('user_progress_v1');
//   final boxV2 = await Hive.openBox<UserProgressV2>('user_progress_v2');

//   for (final key in boxV1.keys) {
//     final old = boxV1.get(key) as UserProgress;
//     final newObj = UserProgressV2(
//       lessonId: old.lessonId,
//       score: old.score,
//       timeSpent: old.timeSpent,
//       lastUpdated: DateTime.now(),
//     );
//     await boxV2.put(key, newObj);
//   }

//   await boxV1.close();
//   // Có thể xóa boxV1 sau khi xác minh an toàn
// }
