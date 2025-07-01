import 'package:flutter/material.dart';
import '../../app/service/storage_service.dart';

class SettingsLocalRepository {
  static const String _languageKey = 'selectedLanguage';
  static const String _countryKey = 'selectedCountry';
  static const String _isFirstTimeKey = 'isFirstTime';

  static const String _isDarkThemeKey = 'isDarkTheme';

  static Locale loadLanguage() {
    String? languageCode = StorageService.getString(_languageKey);
    String? countryCode = StorageService.getString(_countryKey);
    if (languageCode != null && countryCode != null) {
      return Locale(languageCode, countryCode);
    }
    return const Locale('en', 'US');
  }

  static void storeLanguage(Locale locale) {
    StorageService.setString(_languageKey, locale.languageCode);
    StorageService.setString(_countryKey, locale.countryCode ?? '');
  }

  static bool isAppOpenedForFirstTime() {
    return StorageService.getBool(_isFirstTimeKey) ?? true;
  }

  static void markAppAsOpened() {
    StorageService.setBool(_isFirstTimeKey, false);
  }

  static bool loadTheme() {
    return StorageService.getBool(_isDarkThemeKey) ?? false;
  }

  static void storeTheme(bool isDark) {
    StorageService.setBool(_isDarkThemeKey, isDark);
  }
}

