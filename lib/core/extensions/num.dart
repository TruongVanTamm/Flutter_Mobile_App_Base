import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

extension NumExtension on num {
  /// Calculates the scale depending on the device's screen size
  double get s {
    double scale = 0.729;

    if (Device.screenType == ScreenType.tablet) {
      scale = 0.525;
    }

    return (this * (Device.width / 3) / 100) * scale;
  }

  /// 12345678 => 12.345.678
  String get dotFormat => NumberFormat('#,##0.###', 'vi').format(this);

  Widget get heightBox => SizedBox(height: toDouble());

  Widget get widthBox => SizedBox(width: toDouble());
}

extension DoubleExtension on double {
  double roundFixed(int? fractionDigits) =>
      double.parse(toStringAsFixed(fractionDigits ?? 0));

  double roundDown(int? fractionDigits) {
    num factor = pow(10, fractionDigits ?? 0);
    return (this * factor).floor() / factor;
  }

  double roundUp(int? fractionDigits) {
    num factor = pow(10, fractionDigits ?? 0);
    return (this * factor).ceil() / factor;
  }

  String formatDisplay() {
    if (this == toInt()) {
      return toInt().toString();
    } else {
      return toString();
    }
  }
}
