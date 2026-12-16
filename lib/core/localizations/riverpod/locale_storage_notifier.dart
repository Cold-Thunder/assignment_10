
import 'dart:ui';

import 'package:assignment/core/localizations/riverpod/locale_storage_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../storage/locale_storage_service.dart';
import '../app_locale.dart';

class LocaleStorageNotifier extends Notifier<LocaleStorageState>{
  @override
  LocaleStorageState build() => LocaleStorageState();

  final LocaleStorageService storageService;

  LocaleStorageNotifier(this.storageService): super();

  Future<void> loadInitialLocale(Locale deviceLocale) async {
    final savedCode = await storageService.getSavedLocale();

    if (savedCode != null) {
      state = state.copyWith(
        locale: Locale(savedCode)
      );
      return;
    }

    if (AppLocale.supportedLocales
        .any((locale) => locale.languageCode == deviceLocale.languageCode)) {
      state = state.copyWith(
        locale: Locale(deviceLocale.languageCode)
      );
    } else {
      state = state.copyWith(
        locale: AppLocale.english
      );
    }
  }

  Future<void> changeLocale(Locale locale) async {
    state = state.copyWith(
        locale: locale
    );
    debugPrint('locale change : ${locale.languageCode}');
    await storageService.saveLocale(locale.languageCode);
  }


}