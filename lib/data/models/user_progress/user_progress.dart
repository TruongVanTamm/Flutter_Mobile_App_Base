import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'user_progress.freezed.dart';
part 'user_progress.g.dart';

@freezed
class UserProgress with _$UserProgress {
  @HiveType(typeId: 0, adapterName: 'UserProgressAdapter')
  const factory UserProgress({
    @HiveField(0) required String lessonId,
    @HiveField(1) required int score,
    @HiveField(2) required int secondsSpent,
    @HiveField(3) required DateTime updatedAt,
  }) = _UserProgress;
}
