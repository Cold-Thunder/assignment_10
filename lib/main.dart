import 'dart:async';

import 'package:assignment/core/providers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/storage/local_storage_service.dart';
import 'features/app.dart';
import 'core/di/dependency_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setUpDependencies();
  await LocalStorageService.init();
  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('bn')],
      path: "assets/translations",
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('en'),
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWith((ref) => sharedPreferences),
        ],
        child: const MyApp(),
      ),
    ),
  );
}
