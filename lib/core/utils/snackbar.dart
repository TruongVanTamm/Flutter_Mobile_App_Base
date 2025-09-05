import 'package:another_flushbar/flushbar.dart';
import 'package:easychinese_app/core/constants/durations.dart';
import 'package:easychinese_app/core/services/navigator_service.dart';
import 'package:flutter/material.dart';

void successSnackbar(String title, String message, {Duration? duration}) {
  if (NavigatorService.isNotAvailable) {
    debugPrint('successSnackbar: ContextService.isNotAvailable');
    return;
  }

  Flushbar(
    title: title,
    message: message,
    backgroundColor: Colors.green,
    flushbarPosition: FlushbarPosition.TOP,
    margin: const EdgeInsets.all(10),
    borderRadius: BorderRadius.circular(12),
    duration: duration ?? time3s,
  ).show(NavigatorService.context!);
}

void errorSnackbar(String title, String message) {
  if (NavigatorService.isNotAvailable) {
    debugPrint('successSnackbar: ContextService.isNotAvailable');
    return;
  }

  Flushbar(
    title: title,
    message: message,
    backgroundColor: const Color.fromRGBO(235, 87, 87, 1),
    flushbarPosition: FlushbarPosition.TOP,
    margin: const EdgeInsets.all(10),
    borderRadius: BorderRadius.circular(12),
    duration: time3s,
  ).show(NavigatorService.context!);
}
