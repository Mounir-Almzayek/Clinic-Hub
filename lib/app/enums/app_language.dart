import 'dart:ui';

enum AppLanguage {
  english(Locale('en', 'US')),
  arabic(Locale('ar', 'SY'));

  final Locale locale;
  const AppLanguage(this.locale);

  static AppLanguage fromLocale(Locale locale) {
    return AppLanguage.values.firstWhere(
          (lang) => lang.locale.languageCode == locale.languageCode,
      orElse: () => AppLanguage.english,
    );
  }
}