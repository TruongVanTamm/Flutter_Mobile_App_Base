import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required String id,
    required String email,
    required String name,
    String? avatar,
    @Default(false) bool isPremium,
    @Default('free') String subscriptionType,
    DateTime? subscriptionExpiryDate,
    @Default([]) List<String> completedCourses,
    @Default(0) int totalPoints,
    DateTime? lastActiveDate,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
