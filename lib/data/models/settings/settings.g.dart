// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SettingsImpl _$$SettingsImplFromJson(Map<String, dynamic> json) =>
    _$SettingsImpl(
      language: json['language'] as String? ?? 'vi',
      audioSpeed: (json['audioSpeed'] as num?)?.toDouble() ?? 1.0,
    );

Map<String, dynamic> _$$SettingsImplToJson(_$SettingsImpl instance) =>
    <String, dynamic>{
      'language': instance.language,
      'audioSpeed': instance.audioSpeed,
    };
