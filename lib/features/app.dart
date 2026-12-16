import 'dart:ui';

import 'package:assignment/app/routers/app_router.dart';
import 'package:assignment/app/themes/app_theme.dart';
import 'package:assignment/app/themes/riverpod/theme_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/localizations/riverpod/locale_storage_provider.dart';


class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyApp();
}

class _MyApp extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final deviceLocale = PlatformDispatcher.instance.locale;
      ref.read(themeProvider.notifier).setThemeMode();
      ref.read(localeStorageProvider.notifier).loadInitialLocale(deviceLocale);
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeState = ref.watch(themeProvider);
    debugPrint('theme data : ${themeState.mode.name}');
    return MaterialApp.router(
      title: 'Assignment',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeState.mode,
    );
  }
}
