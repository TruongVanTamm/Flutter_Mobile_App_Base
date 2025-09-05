import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization_loader/easy_localization_loader.dart';
import 'package:flutter/material.dart';

class EasyLocalizationConfig extends StatelessWidget {
  final Widget child;

  const EasyLocalizationConfig({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      saveLocale: true,
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      supportedLocales: _supportedLocales,
      assetLoader: const JsonAssetLoader(),
      child: child,
    );
  }
}

const _supportedLocales = [
  Locale('en'),
  Locale('vi'),
  Locale('ar'),
  Locale('ca'),
  Locale('cs'),
  Locale('da'),
  Locale('de'),
  Locale('es'),
  Locale('fr'),
  Locale('hr'),
  Locale('id'),
  Locale('it'),
  Locale('ja'),
  Locale('ko'),
  Locale('ms'),
  Locale('nl'),
  Locale('pl'),
  Locale('pt'),
  Locale('sk'),
  Locale('th'),
  Locale('tr'),
  Locale('zh', ''),
  Locale('zh', 'Hant'),
];
