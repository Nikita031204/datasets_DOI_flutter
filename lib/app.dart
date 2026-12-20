import 'package:shared_preferences/shared_preferences.dart';

import 'common/settings/settings_storage.dart';
import 'features/doi/data/data_sources/local_doi_data_source.dart';
import 'features/doi/data/favorites_repository.dart';
import 'features/doi/domain/doi_record.dart';
import 'features/doi/presentation/bloc/favorites/favorites_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:dio/dio.dart';

import 'common/navigation/app_router.dart';
import 'common/network/dio_client.dart';
import 'features/doi/data/api/doi_api.dart';
import 'features/doi/data/data_sources/network_doi_data_source.dart';
import 'common/settings/app_settings_cubit.dart';
import 'common/theme/app_theme.dart';
import 'features/doi/data/doi_repository.dart';
import 'features/doi/domain/i_doi_repository.dart';
import 'features/doi/presentation/bloc/list/doi_list_cubit.dart';
import 'l10n/app_localizations.dart';

class DoiCatalogApp extends StatefulWidget {
  const DoiCatalogApp({
    super.key,
    this.repository,
    required this.settings,
    this.favorites = const [],
  });

  final SettingsStorage settings;
  final List<DoiRecord> favorites;

  final IDoiRepository? repository;

  @override
  State<DoiCatalogApp> createState() => _DoiCatalogAppState();
}

class _DoiCatalogAppState extends State<DoiCatalogApp> {
  late final Dio _dio = DioClient.create();
  final _local = LocalDoiDataSource(SharedPreferencesAsync());
  final _router = AppRoutes.createRouter();
  final _lightTheme = AppTheme.light();
  final _darkTheme = AppTheme.dark();

  @override
  void dispose() {
    _router.dispose();
    _dio.close(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<IDoiRepository>(
      create: (_) =>
          widget.repository ??
          DoiRepository(NetworkDoiDataSource(DoiApi(_dio)), _local),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                FavoritesCubit(FavoritesRepository(_local), widget.favorites),
          ),
          BlocProvider(create: (_) => AppSettingsCubit(widget.settings)),
          BlocProvider(
            create: (context) =>
                DoiListCubit(context.read<IDoiRepository>())..load(),
          ),
        ],
        child: BlocBuilder<AppSettingsCubit, AppSettings>(
          builder: (context, settings) => MaterialApp.router(
            onGenerateTitle: (context) =>
                AppLocalizations.of(context).catalogTitle,
            debugShowCheckedModeBanner: false,
            theme: _lightTheme,
            darkTheme: _darkTheme,
            themeMode: settings.themeMode,
            locale: settings.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: _router,
          ),
        ),
      ),
    );
  }
}
