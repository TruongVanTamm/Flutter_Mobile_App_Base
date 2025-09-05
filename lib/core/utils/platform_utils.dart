// use show Platform to save resource because 'dart:io' is large
import 'dart:io' show Platform;

import 'package:flutter_platform_alert/flutter_platform_alert.dart';

bool isAndroid() {
  return Platform.isAndroid;
}

bool isIos() {
  return Platform.isIOS;
}

Future<CustomButton> showSystemAlert({
  required String windowTitle,
  required String text,
  IconStyle iconStyle = IconStyle.none,
  String? positiveButtonTitle,
  String? negativeButtonTitle,
  String? neutralButtonTitle,
  PlatformAlertOptions? options,
  AlertWindowPosition windowPosition = AlertWindowPosition.parentWindowCenter,
  String iconPath = '',
}) async {
  bool isSwap = false;
  String? positiveButtonTitleFix = positiveButtonTitle;
  String? negativeButtonTitleFix = negativeButtonTitle;

  // swap button position IOS --> negativeButton in lelf side, positiveButton in right side
  if (isIos() &&
      positiveButtonTitle != null &&
      negativeButtonTitle != null &&
      neutralButtonTitle == null) {
    isSwap = true;
    positiveButtonTitleFix = negativeButtonTitle;
    negativeButtonTitleFix = positiveButtonTitle;
  }

  CustomButton result = await FlutterPlatformAlert.showCustomAlert(
    windowTitle: windowTitle,
    text: text,
    iconStyle: iconStyle,
    positiveButtonTitle: positiveButtonTitleFix,
    negativeButtonTitle: negativeButtonTitleFix,
    neutralButtonTitle: neutralButtonTitle,
    options: options,
    windowPosition: windowPosition,
    iconPath: iconPath,
  );

  if (isSwap) {
    if (result == CustomButton.positiveButton) {
      return CustomButton.negativeButton;
    }
    if (result == CustomButton.negativeButton) {
      return CustomButton.positiveButton;
    }
  }

  return result;
}

String getOperatingSystem() {
  return Platform.operatingSystem;
}

String getLanguageCode() {
  return Platform.localeName.split('_').first;
}

String getRegionCode() {
  return Platform.localeName.split('_').last;
}
