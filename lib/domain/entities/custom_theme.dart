import 'package:easychinese_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CustomTheme extends ThemeExtension<CustomTheme> {
  final Map<CustomColor, Color?> colors;

  CustomTheme({required this.colors});

  @override
  CustomTheme copyWith({ThemeExtension<CustomTheme>? newColors}) {
    if (newColors == null) return this;
    if (newColors is! CustomTheme) return this;

    return CustomTheme(colors: {...colors, ...newColors.colors});
  }

  @override
  CustomTheme lerp(ThemeExtension<CustomTheme>? other, double t) {
    if (other is! CustomTheme) return this;
    final newColors = <CustomColor, Color?>{};

    for (final key in colors.keys) {
      newColors[key] = Color.lerp(colors[key], other.colors[key], t);
    }

    return CustomTheme(colors: newColors);
  }
}
