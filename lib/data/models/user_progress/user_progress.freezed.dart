// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$UserProgress {
  @HiveField(0)
  String get lessonId => throw _privateConstructorUsedError;
  @HiveField(1)
  int get score => throw _privateConstructorUsedError;
  @HiveField(2)
  int get secondsSpent => throw _privateConstructorUsedError;
  @HiveField(3)
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Create a copy of UserProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserProgressCopyWith<UserProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProgressCopyWith<$Res> {
  factory $UserProgressCopyWith(
          UserProgress value, $Res Function(UserProgress) then) =
      _$UserProgressCopyWithImpl<$Res, UserProgress>;
  @useResult
  $Res call(
      {@HiveField(0) String lessonId,
      @HiveField(1) int score,
      @HiveField(2) int secondsSpent,
      @HiveField(3) DateTime updatedAt});
}

/// @nodoc
class _$UserProgressCopyWithImpl<$Res, $Val extends UserProgress>
    implements $UserProgressCopyWith<$Res> {
  _$UserProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lessonId = null,
    Object? score = null,
    Object? secondsSpent = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      lessonId: null == lessonId
          ? _value.lessonId
          : lessonId // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      secondsSpent: null == secondsSpent
          ? _value.secondsSpent
          : secondsSpent // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserProgressImplCopyWith<$Res>
    implements $UserProgressCopyWith<$Res> {
  factory _$$UserProgressImplCopyWith(
          _$UserProgressImpl value, $Res Function(_$UserProgressImpl) then) =
      __$$UserProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String lessonId,
      @HiveField(1) int score,
      @HiveField(2) int secondsSpent,
      @HiveField(3) DateTime updatedAt});
}

/// @nodoc
class __$$UserProgressImplCopyWithImpl<$Res>
    extends _$UserProgressCopyWithImpl<$Res, _$UserProgressImpl>
    implements _$$UserProgressImplCopyWith<$Res> {
  __$$UserProgressImplCopyWithImpl(
      _$UserProgressImpl _value, $Res Function(_$UserProgressImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lessonId = null,
    Object? score = null,
    Object? secondsSpent = null,
    Object? updatedAt = null,
  }) {
    return _then(_$UserProgressImpl(
      lessonId: null == lessonId
          ? _value.lessonId
          : lessonId // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      secondsSpent: null == secondsSpent
          ? _value.secondsSpent
          : secondsSpent // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

@HiveType(typeId: 0, adapterName: 'UserProgressAdapter')
class _$UserProgressImpl implements _UserProgress {
  const _$UserProgressImpl(
      {@HiveField(0) required this.lessonId,
      @HiveField(1) required this.score,
      @HiveField(2) required this.secondsSpent,
      @HiveField(3) required this.updatedAt});

  @override
  @HiveField(0)
  final String lessonId;
  @override
  @HiveField(1)
  final int score;
  @override
  @HiveField(2)
  final int secondsSpent;
  @override
  @HiveField(3)
  final DateTime updatedAt;

  @override
  String toString() {
    return 'UserProgress(lessonId: $lessonId, score: $score, secondsSpent: $secondsSpent, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProgressImpl &&
            (identical(other.lessonId, lessonId) ||
                other.lessonId == lessonId) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.secondsSpent, secondsSpent) ||
                other.secondsSpent == secondsSpent) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, lessonId, score, secondsSpent, updatedAt);

  /// Create a copy of UserProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProgressImplCopyWith<_$UserProgressImpl> get copyWith =>
      __$$UserProgressImplCopyWithImpl<_$UserProgressImpl>(this, _$identity);
}

abstract class _UserProgress implements UserProgress {
  const factory _UserProgress(
      {@HiveField(0) required final String lessonId,
      @HiveField(1) required final int score,
      @HiveField(2) required final int secondsSpent,
      @HiveField(3) required final DateTime updatedAt}) = _$UserProgressImpl;

  @override
  @HiveField(0)
  String get lessonId;
  @override
  @HiveField(1)
  int get score;
  @override
  @HiveField(2)
  int get secondsSpent;
  @override
  @HiveField(3)
  DateTime get updatedAt;

  /// Create a copy of UserProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProgressImplCopyWith<_$UserProgressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
