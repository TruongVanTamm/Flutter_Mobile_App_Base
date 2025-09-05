import 'package:flutter/material.dart';

class NavigatorService {
  NavigatorService._();

  static final navigatorKey = GlobalKey<NavigatorState>();

  static bool get isAvailable {
    return navigatorKey.currentContext != null;
  }

  static bool get isNotAvailable {
    return !isAvailable;
  }

  static BuildContext? get context {
    return navigatorKey.currentContext;
  }
}
