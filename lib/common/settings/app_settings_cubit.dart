import 'settings_storage.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@immutable
class AppSettings {
  const AppSettings({required this.themeMode, required this.locale});

  final ThemeMode themeMode;
  final Locale locale;
}

class AppSettingsCubit extends Cubit<AppSettings> {
  AppSettingsCubit(this._storage)
    : super(
        AppSettings(themeMode: _storage.themeMode, locale: _storage.locale),
      );
  final SettingsStorage _storage;
  Future<void> _pending = Future.value();

  void toggleTheme(Brightness currentBrightness) {
    emit(
      AppSettings(
        themeMode: currentBrightness == Brightness.dark
            ? ThemeMode.light
            : ThemeMode.dark,
        locale: state.locale,
      ),
    );
    _pending = _pending
        .then((_) => _storage.saveTheme(state.themeMode))
        .catchError((Object _) {});
  }

  void setLocale(Locale locale) {
    emit(AppSettings(themeMode: state.themeMode, locale: locale));
    _pending = _pending
        .then((_) => _storage.saveLocale(locale))
        .catchError((Object _) {});
  }
}
