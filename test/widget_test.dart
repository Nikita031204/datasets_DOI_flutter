import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:doi_catalog/app.dart';

import 'fixtures/test_repository.dart';

import 'package:doi_catalog/features/doi/presentation/view/doi_list_screen.dart';

void main() {
  testWidgets('список каталога загружается и ищется по названию', (
    tester,
  ) async {
    await tester.pumpWidget(DoiCatalogApp(repository: createTestRepository()));

    expect(find.byType(DoiListScreen), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Каталог DOI'), findsOneWidget);
    expect(find.text('Записей в каталоге: 20'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zooplankton');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();

    expect(find.text('Найдено: 1'), findsOneWidget);
    expect(find.textContaining('Baltic Sea zooplankton'), findsOneWidget);
  });

  test('репозиторий возвращает запись по DOI или null', () async {
    final repo = createTestRepository();

    expect(
      (await repo.getByDoi('10.1029/2023gl107894'))?.doi,
      '10.1029/2023gl107894',
    );
    expect(await repo.getByDoi('10.9999/does-not-exist'), isNull);
  });

  testWidgets('тап по relatedIdentifier открывает карточку связанной записи', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 2600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(DoiCatalogApp(repository: createTestRepository()));
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining('Global Sea Surface Temperature'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Accelerated warming'), findsNothing);

    await tester.tap(find.text('10.1234/ncomms.2024.1987'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Accelerated warming shifts'), findsOneWidget);
  });
}
