// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      avatar: json['avatar'] as String?,
      isPremium: json['isPremium'] as bool? ?? false,
      subscriptionType: json['subscriptionType'] as String? ?? 'free',
      subscriptionExpiryDate: json['subscriptionExpiryDate'] == null
          ? null
          : DateTime.parse(json['subscriptionExpiryDate'] as String),
      completedCourses: (json['completedCourses'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      totalPoints: (json['totalPoints'] as num?)?.toInt() ?? 0,
      lastActiveDate: json['lastActiveDate'] == null
          ? null
          : DateTime.parse(json['lastActiveDate'] as String),
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'name': instance.name,
      'avatar': instance.avatar,
      'isPremium': instance.isPremium,
      'subscriptionType': instance.subscriptionType,
      'subscriptionExpiryDate':
          instance.subscriptionExpiryDate?.toIso8601String(),
      'completedCourses': instance.completedCourses,
      'totalPoints': instance.totalPoints,
      'lastActiveDate': instance.lastActiveDate?.toIso8601String(),
    };
