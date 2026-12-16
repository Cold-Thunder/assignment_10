import 'package:assignment/core/di/dependency_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'locale_storage_notifier.dart';
import 'locale_storage_state.dart';

final localeStorageProvider =
NotifierProvider<LocaleStorageNotifier, LocaleStorageState>(
      () => LocaleStorageNotifier(localeStorageServices),
);