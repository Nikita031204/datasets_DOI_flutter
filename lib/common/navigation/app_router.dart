import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/doi/presentation/view/doi_detail_screen.dart';
import '../layout/catalog_layout.dart';
import '../../features/doi/presentation/view/favorites_screen.dart';
import '../../l10n/app_localizations.dart';

abstract final class AppRoutes {
  static const catalog = '/';

  static const _doiPath = '/doi/:id(.+)';

  static String detail(String doi) =>
      Uri(pathSegments: ['', 'doi', ...doi.split('/')]).toString();

  static GoRouter createRouter() {
    GoRouter.optionURLReflectsImperativeAPIs = true;
    return GoRouter(
      errorBuilder: (context, _) {
        final l10n = AppLocalizations.of(context);
        return Scaffold(
          appBar: AppBar(title: Text(l10n.pageNotFound)),
          body: Center(
            child: FilledButton.tonal(
              onPressed: () => context.go(catalog),
              child: Text(l10n.backToCatalog),
            ),
          ),
        );
      },
      routes: [
        ShellRoute(
          builder: (context, state, child) =>
              CatalogLayout(isCatalog: state.uri.path == catalog, child: child),
          routes: [
            GoRoute(path: catalog, builder: (_, _) => const SizedBox.shrink()),
            GoRoute(
              path: '/favorites',
              builder: (_, _) => const FavoritesScreen(),
            ),
            GoRoute(
              path: _doiPath,
              builder: (_, state) => DoiDetailScreen(
                key: ValueKey(state.pathParameters['id']),
                doi: state.pathParameters['id']!,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
