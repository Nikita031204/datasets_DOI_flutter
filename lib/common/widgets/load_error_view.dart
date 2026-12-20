import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../network/load_exception.dart';

class LoadErrorView extends StatelessWidget {
  const LoadErrorView({super.key, required this.error, required this.onRetry});

  final LoadException error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final message = switch (error) {
      ConnectionLoadException() => l10n.errorNoConnection,
      TimeoutLoadException() => l10n.errorTimeout,
      HttpLoadException(:final statusCode) =>
        statusCode == null ? l10n.errorHttpUnknown : l10n.errorHttp(statusCode),
      InvalidDataLoadException() => l10n.errorInvalidData,
      CancelledLoadException() => l10n.errorCancelled,
    };
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off_outlined, size: 48),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.tonal(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}
