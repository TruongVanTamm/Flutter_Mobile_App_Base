import 'package:easychinese_app/core/constants/colors.dart';
import 'package:easychinese_app/core/extensions/num.dart';
import 'package:easychinese_app/core/extensions/custom_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum CustomColor { lightBlueBg }

final lightTheme = ThemeData(
  primaryColor: Colors.white,
  colorScheme: ColorScheme.light(),
  extensions: [
    CustomTheme(colors: {CustomColor.lightBlueBg: Colors.blue}),
  ],
  checkboxTheme: CheckboxThemeData(
    shape: const CircleBorder(),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.green;
      }
      return Colors.white;
    }),
    side: WidgetStateBorderSide.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const BorderSide(color: greenColor1);
      }
      return const BorderSide(color: Color(0xffC2C2C2));
    }),
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: bluePrimaryColor,
  ),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    toolbarHeight: 56.s,
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    shadowColor: Colors.transparent,
    backgroundColor: appbarBackground,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: 16.s,
      fontWeight: FontWeight.w700,
      color: textBlackColor,
    ),
    surfaceTintColor: Colors.transparent,
  ),
  fontFamily: 'roboto',
  textTheme: TextTheme(
    bodyLarge: TextStyle(
      fontSize: 16.s,
      fontWeight: FontWeight.w400,
      color: textBlackColor,
    ),
    bodyMedium: TextStyle(
      fontSize: 16.s,
      fontWeight: FontWeight.w400,
      color: textBlackColor,
    ),
  ),
  dialogTheme: const DialogTheme(backgroundColor: Colors.white),
  inputDecorationTheme: const InputDecorationTheme(
    hintStyle: TextStyle(color: Colors.grey),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(foregroundColor: textBlackColor),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: textBlackColor),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(foregroundColor: textBlackColor),
  ),
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Colors.black,
  colorScheme: const ColorScheme.dark(),
  extensions: [
    CustomTheme(colors: {CustomColor.lightBlueBg: Colors.yellow}),
  ],
  checkboxTheme: CheckboxThemeData(
    shape: const CircleBorder(),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.green;
      }
      return Colors.white;
    }),
    side: WidgetStateBorderSide.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const BorderSide(color: greenColor1);
      }
      return const BorderSide(color: Color(0xffC2C2C2));
    }),
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: bluePrimaryColor,
  ),
  scaffoldBackgroundColor: const Color.fromRGBO(14, 13, 18, 1),
  appBarTheme: AppBarTheme(
    toolbarHeight: 56.s,
    systemOverlayStyle: SystemUiOverlayStyle.light,
    shadowColor: Colors.transparent,
    backgroundColor: Colors.black,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: 16.s,
      fontWeight: FontWeight.w700,
      color: Colors.white,
    ),
    surfaceTintColor: Colors.transparent,
  ),
  fontFamily: 'roboto',
  textTheme: TextTheme(
    bodyLarge: TextStyle(
      fontSize: 16.s,
      fontWeight: FontWeight.w400,
      color: Colors.white,
    ),
    bodyMedium: TextStyle(
      fontSize: 16.s,
      fontWeight: FontWeight.w400,
      color: Colors.white,
    ),
  ),
  dialogTheme: const DialogTheme(backgroundColor: Colors.white),
  inputDecorationTheme: const InputDecorationTheme(
    hintStyle: TextStyle(color: Colors.grey),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      shadowColor: Colors.white,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: Colors.white,
      shadowColor: Colors.white,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.white,
      shadowColor: Colors.white,
    ),
  ),
);
