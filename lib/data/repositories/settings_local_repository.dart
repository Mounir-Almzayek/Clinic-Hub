import 'package:flutter/material.dart';
import '../../app/service/storage_service.dart';

class SettingsLocalRepository {
  static const String _languageKey = 'selectedLanguage';
  static const String _countryKey = 'selectedCountry';
  static const String _isFirstTimeKey = 'isFirstTime';

  static const String _isDarkThemeKey = 'isDarkTheme';

  static Locale loadLanguage() {
    final String? storedLanguageCode = StorageService.getString(_languageKey);
    final String? storedCountryCode = StorageService.getString(_countryKey);

    if (storedLanguageCode != null) {
      if (storedCountryCode != null && storedCountryCode.isNotEmpty) {
        return Locale(storedLanguageCode, storedCountryCode);
      }
      return Locale(storedLanguageCode);
    }

    // First run: fall back to device locale instead of hard-coded English
    try {
      final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
      return Locale(deviceLocale.languageCode, deviceLocale.countryCode);
    } catch (_) {
      return const Locale('en', 'US');
    }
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
