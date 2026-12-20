import 'package:shared_preferences/shared_preferences.dart';

import 'features/doi/data/data_sources/local_doi_data_source.dart';

import 'package:flutter/material.dart';

import 'app.dart';
import 'common/settings/settings_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await SettingsStorage.create();
  final favorites = await LocalDoiDataSource(SharedPreferencesAsync())
      .readFavorites();
  runApp(DoiCatalogApp(settings: settings, favorites: favorites));
}
