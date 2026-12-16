import 'dart:ui';

class AppLocale {
  static const bengali = Locale('bn');
  static const english = Locale('en');
  static const arabic = Locale('ar');

  static const supportedLocales= [
    bengali,
    english,
  ];

  static const supportedLocalesTitle= [
    "বাংলা",
    "English",
  ];

  static String getTitle(Locale locale) {
    final index = supportedLocales.indexWhere(
          (e) => e.languageCode == locale.languageCode,
    );

    return index == -1 ? supportedLocalesTitle[1] : supportedLocalesTitle[index];
  }
}