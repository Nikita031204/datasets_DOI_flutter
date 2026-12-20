import 'package:flutter/material.dart';

import '../../features/doi/presentation/view/doi_list_screen.dart';
import '../../l10n/app_localizations.dart';

class CatalogLayout extends StatelessWidget {
  const CatalogLayout({
    super.key,
    required this.child,
    required this.isCatalog,
  });
  final Widget child;
  final bool isCatalog;
  static const wideThreshold = 840.0;
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= wideThreshold;
    return Material(
      child: Row(
        children: [
          Offstage(
            offstage: !wide && !isCatalog,
            child: SizedBox(
              width: wide
                  ? MediaQuery.sizeOf(context).width * 0.4
                  : MediaQuery.sizeOf(context).width,
              child: const DoiListScreen(),
            ),
          ),
          if (wide) const VerticalDivider(width: 1),
          if (wide || !isCatalog)
            Expanded(
              child: wide && isCatalog
                  ? Center(
                      child: Text(AppLocalizations.of(context).selectRecord),
                    )
                  : child,
            ),
        ],
      ),
    );
  }
}
