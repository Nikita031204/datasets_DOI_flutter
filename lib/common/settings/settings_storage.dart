import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  SettingsStorage(this._preferences);
  final SharedPreferencesWithCache _preferences;
  static const _themeKey = 'doi.theme';
  static const _localeKey = 'doi.locale';
  static Future<SettingsStorage> create() async => SettingsStorage(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {_themeKey, _localeKey},
      ),
    ),
  );
  ThemeMode get themeMode => switch (_preferences.getString(_themeKey)) {
    'dark' => ThemeMode.dark,
    'light' => ThemeMode.light,
    _ => ThemeMode.system,
  };
  Locale get locale =>
      Locale(_preferences.getString(_localeKey) == 'en' ? 'en' : 'ru');
  Future<void> saveTheme(ThemeMode mode) =>
      _preferences.setString(_themeKey, mode.name);
  Future<void> saveLocale(Locale locale) =>
      _preferences.setString(_localeKey, locale.languageCode);
}
