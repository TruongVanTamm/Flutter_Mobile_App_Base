import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:easychinese_app/core/services/audio_service.dart';
import 'package:easychinese_app/core/services/hanzi_writer_service.dart';
import 'package:easychinese_app/core/services/network_status_service.dart';
import 'package:easychinese_app/core/theme/app_theme.dart';
import 'package:easychinese_app/core/services/app_config_service.dart';
import 'package:easychinese_app/core/config/easy_localization_config.dart';
import 'package:easychinese_app/core/routers/app_router.dart';
import 'package:easychinese_app/data/services/shared_prefs.dart';
import 'package:easychinese_app/data/models/user_progress/user_progress.dart';
import 'package:easychinese_app/presentation/providers/app_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sizer/sizer.dart';

const int kCurrentDbVersion = 1;

Future<void> main() async {
  await AppConfigService.init();
  await SharedPrefs.init();

  await Future.wait([
    Hive.initFlutter(),
    HanziWriterService.init(),
    AudioPlayerService.init(),
    NetworkStatusService().initialize(),
  ]);

  Hive.registerAdapter(UserProgressAdapter());
  await Hive.openBox<UserProgress>('user_progress');

  runApp(const ProviderScope(child: EasyLocalizationConfig(child: MyApp())));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appThemeMode = ref.watch(appThemeModeProvider);
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp.router(
          routerConfig: appRouter,
          title: AppConfigService.appName,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: appThemeMode, // Use theme from app state
          debugShowCheckedModeBanner: false,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          // home: HomeScreen(),
        );
      },
    );
  }
}
