import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/navigation/app_router.dart';
import '../../../../common/platform/export_result.dart';
import '../../../../common/widgets/app_settings_actions.dart';
import '../../../../l10n/app_localizations.dart';
import '../bloc/favorites/favorites_cubit.dart';
import 'widgets/doi_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: Text(l10n.favorites),
          actions: [
            const ThemeAction(),
            const LanguageAction(),
            IconButton(
              tooltip: l10n.exportFavorites,
              icon: const Icon(Icons.download),
              onPressed: state.busy
                  ? null
                  : context.read<FavoritesCubit>().export,
            ),
          ],
        ),
        body: Column(
          children: [
            if (state.result != null)
              Padding(
                padding: const EdgeInsets.all(12),
                child: SelectableText(switch (state.result!) {
                  ExportSaved(:final path) => l10n.exportSaved(path),
                  ExportDownloaded() => l10n.exportDownloaded,
                  ExportUnsupported() => l10n.exportUnsupported,
                  ExportFailed() => l10n.exportFailed,
                }),
              ),
            Expanded(
              child: state.records.isEmpty
                  ? Center(child: Text(l10n.noFavorites))
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.records.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) => DoiCard(
                        record: state.records[index],
                        onTap: () => context.push(
                          AppRoutes.detail(state.records[index].doi),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
