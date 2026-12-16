import 'dart:ui';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../app_locale.dart';

part 'locale_storage_state.freezed.dart';

@freezed
abstract class LocaleStorageState with _$LocaleStorageState{
  const factory LocaleStorageState({
    @Default(AppLocale.english) Locale locale,
}) = _LocalStorageState;

  const LocaleStorageState._();
}