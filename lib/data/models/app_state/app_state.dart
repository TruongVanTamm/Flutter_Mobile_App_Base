import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_state.freezed.dart';

@freezed
class AppState with _$AppState {
  const factory AppState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialized,
    String? error,
    @Default(ThemeMode.dark) ThemeMode theme,
    @Default(AppLanguage.vietnamese) AppLanguage language,
  }) = _AppState;
}

enum AppLanguage { vietnamese, english }
