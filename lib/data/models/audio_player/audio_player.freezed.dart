// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_player.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AudioPlayerState {
  AudioStatus get status => throw _privateConstructorUsedError;
  double get position => throw _privateConstructorUsedError;
  double get duration => throw _privateConstructorUsedError;
  double get speed => throw _privateConstructorUsedError;
  double get volume => throw _privateConstructorUsedError;
  String? get currentAudioId => throw _privateConstructorUsedError;
  String? get currentAudioUrl => throw _privateConstructorUsedError;
  bool get isLooping => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of AudioPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AudioPlayerStateCopyWith<AudioPlayerState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AudioPlayerStateCopyWith<$Res> {
  factory $AudioPlayerStateCopyWith(
          AudioPlayerState value, $Res Function(AudioPlayerState) then) =
      _$AudioPlayerStateCopyWithImpl<$Res, AudioPlayerState>;
  @useResult
  $Res call(
      {AudioStatus status,
      double position,
      double duration,
      double speed,
      double volume,
      String? currentAudioId,
      String? currentAudioUrl,
      bool isLooping,
      String? errorMessage});
}

/// @nodoc
class _$AudioPlayerStateCopyWithImpl<$Res, $Val extends AudioPlayerState>
    implements $AudioPlayerStateCopyWith<$Res> {
  _$AudioPlayerStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AudioPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? position = null,
    Object? duration = null,
    Object? speed = null,
    Object? volume = null,
    Object? currentAudioId = freezed,
    Object? currentAudioUrl = freezed,
    Object? isLooping = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AudioStatus,
      position: null == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as double,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as double,
      speed: null == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double,
      volume: null == volume
          ? _value.volume
          : volume // ignore: cast_nullable_to_non_nullable
              as double,
      currentAudioId: freezed == currentAudioId
          ? _value.currentAudioId
          : currentAudioId // ignore: cast_nullable_to_non_nullable
              as String?,
      currentAudioUrl: freezed == currentAudioUrl
          ? _value.currentAudioUrl
          : currentAudioUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isLooping: null == isLooping
          ? _value.isLooping
          : isLooping // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AudioPlayerStateImplCopyWith<$Res>
    implements $AudioPlayerStateCopyWith<$Res> {
  factory _$$AudioPlayerStateImplCopyWith(_$AudioPlayerStateImpl value,
          $Res Function(_$AudioPlayerStateImpl) then) =
      __$$AudioPlayerStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {AudioStatus status,
      double position,
      double duration,
      double speed,
      double volume,
      String? currentAudioId,
      String? currentAudioUrl,
      bool isLooping,
      String? errorMessage});
}

/// @nodoc
class __$$AudioPlayerStateImplCopyWithImpl<$Res>
    extends _$AudioPlayerStateCopyWithImpl<$Res, _$AudioPlayerStateImpl>
    implements _$$AudioPlayerStateImplCopyWith<$Res> {
  __$$AudioPlayerStateImplCopyWithImpl(_$AudioPlayerStateImpl _value,
      $Res Function(_$AudioPlayerStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AudioPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? position = null,
    Object? duration = null,
    Object? speed = null,
    Object? volume = null,
    Object? currentAudioId = freezed,
    Object? currentAudioUrl = freezed,
    Object? isLooping = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_$AudioPlayerStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AudioStatus,
      position: null == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as double,
      duration: null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as double,
      speed: null == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double,
      volume: null == volume
          ? _value.volume
          : volume // ignore: cast_nullable_to_non_nullable
              as double,
      currentAudioId: freezed == currentAudioId
          ? _value.currentAudioId
          : currentAudioId // ignore: cast_nullable_to_non_nullable
              as String?,
      currentAudioUrl: freezed == currentAudioUrl
          ? _value.currentAudioUrl
          : currentAudioUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isLooping: null == isLooping
          ? _value.isLooping
          : isLooping // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$AudioPlayerStateImpl implements _AudioPlayerState {
  const _$AudioPlayerStateImpl(
      {this.status = AudioStatus.stopped,
      this.position = 0.0,
      this.duration = 0.0,
      this.speed = 1.0,
      this.volume = 1.0,
      this.currentAudioId,
      this.currentAudioUrl,
      this.isLooping = false,
      this.errorMessage});

  @override
  @JsonKey()
  final AudioStatus status;
  @override
  @JsonKey()
  final double position;
  @override
  @JsonKey()
  final double duration;
  @override
  @JsonKey()
  final double speed;
  @override
  @JsonKey()
  final double volume;
  @override
  final String? currentAudioId;
  @override
  final String? currentAudioUrl;
  @override
  @JsonKey()
  final bool isLooping;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'AudioPlayerState(status: $status, position: $position, duration: $duration, speed: $speed, volume: $volume, currentAudioId: $currentAudioId, currentAudioUrl: $currentAudioUrl, isLooping: $isLooping, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AudioPlayerStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.speed, speed) || other.speed == speed) &&
            (identical(other.volume, volume) || other.volume == volume) &&
            (identical(other.currentAudioId, currentAudioId) ||
                other.currentAudioId == currentAudioId) &&
            (identical(other.currentAudioUrl, currentAudioUrl) ||
                other.currentAudioUrl == currentAudioUrl) &&
            (identical(other.isLooping, isLooping) ||
                other.isLooping == isLooping) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, position, duration,
      speed, volume, currentAudioId, currentAudioUrl, isLooping, errorMessage);

  /// Create a copy of AudioPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AudioPlayerStateImplCopyWith<_$AudioPlayerStateImpl> get copyWith =>
      __$$AudioPlayerStateImplCopyWithImpl<_$AudioPlayerStateImpl>(
          this, _$identity);
}

abstract class _AudioPlayerState implements AudioPlayerState {
  const factory _AudioPlayerState(
      {final AudioStatus status,
      final double position,
      final double duration,
      final double speed,
      final double volume,
      final String? currentAudioId,
      final String? currentAudioUrl,
      final bool isLooping,
      final String? errorMessage}) = _$AudioPlayerStateImpl;

  @override
  AudioStatus get status;
  @override
  double get position;
  @override
  double get duration;
  @override
  double get speed;
  @override
  double get volume;
  @override
  String? get currentAudioId;
  @override
  String? get currentAudioUrl;
  @override
  bool get isLooping;
  @override
  String? get errorMessage;

  /// Create a copy of AudioPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AudioPlayerStateImplCopyWith<_$AudioPlayerStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
