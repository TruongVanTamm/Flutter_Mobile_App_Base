// import 'package:freezed_annotation/freezed_annotation.dart';
// import 'package:hive/hive.dart';

// part 'lesson_cache.freezed.dart';
// part 'lesson_cache.g.dart';

// @freezed
// class LessonCache with _$LessonCache {
//   @HiveType(typeId: 10, adapterName: 'LessonCacheAdapter')
//   const factory LessonCache({
//     @HiveField(0) required String id,
//     @HiveField(1) required String title,
//     @HiveField(2) required String content,
//     @HiveField(3) String? localAudioPath,
//     @HiveField(4) required DateTime cachedAt,
//     @HiveField(5) required DateTime lastAccessed,
//   }) = _LessonCache;

//   factory LessonCache.fromJson(Map<String, dynamic> json) =>
//       _$LessonCacheFromJson(json);
// }
