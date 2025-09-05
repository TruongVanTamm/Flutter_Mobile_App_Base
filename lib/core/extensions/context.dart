import 'package:easychinese_app/core/theme/app_theme.dart';
import 'package:easychinese_app/domain/entities/custom_theme.dart';
import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  /// Get MediaQuery Screen Size
  Size get screenSize => MediaQuery.sizeOf(this);

  /// Get MediaQuery Screen Density
  double get screenDensity => MediaQuery.devicePixelRatioOf(this);

  /// Get MediaQuery Screen Width
  double get screenWidth => screenSize.width;

  /// Get MediaQuery Screen Height
  double get screenHeight => screenSize.height;

  /// Get MediaQuery Screen Width in percentage
  double get percentWidth => screenWidth / 100;

  /// Get MediaQuery Screen height in percentage
  double get percentHeight => screenHeight / 100;

  Color getCustomTheme(CustomColor key) {
    final theme = Theme.of(this);
    final themeExtension = theme.extension<CustomTheme>();

    if (themeExtension == null) {
      debugPrint(
        '[CustomTheme] extension is null. Please add it in theme.dart',
      );
      return Colors.transparent;
    }

    final color = themeExtension.colors[key];

    if (color == null) {
      debugPrint(
        'Color [$key] in *${theme.brightness.name}* theme is null. Please add it in theme.dart',
      );
      return Colors.transparent;
    }

    return color;
  }
}
