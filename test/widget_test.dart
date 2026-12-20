import 'package:doi_catalog/common/settings/settings_storage.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:doi_catalog/app.dart';

import 'fixtures/test_repository.dart';

import 'package:doi_catalog/features/doi/presentation/view/doi_list_screen.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });
  testWidgets('список каталога загружается и ищется по названию', (
    tester,
  ) async {
    await tester.pumpWidget(
      DoiCatalogApp(
        repository: createTestRepository(),
        settings: await SettingsStorage.create(),
      ),
    );

    expect(find.byType(DoiListScreen), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Каталог DOI'), findsOneWidget);
    expect(find.text('Записей в каталоге: 20'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zooplankton');
    await tester.pump();

    expect(find.text('Найдено: 1 из 20'), findsOneWidget);
    expect(find.textContaining('Baltic Sea zooplankton'), findsOneWidget);
  });

  test('репозиторий возвращает запись по DOI или null', () async {
    final repo = createTestRepository();

    expect(
      (await repo.getByDoi('10.1029/2023gl107894')).value?.doi,
      '10.1029/2023gl107894',
    );
    expect((await repo.getByDoi('10.9999/does-not-exist')).value, isNull);
  });

  testWidgets('тап по relatedIdentifier открывает карточку связанной записи', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    tester.view.physicalSize = const Size(800, 3600);

    await tester.pumpWidget(
      DoiCatalogApp(
        repository: createTestRepository(),
        settings: await SettingsStorage.create(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining('Global Sea Surface Temperature'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Accelerated warming'), findsNothing);

    await tester.tap(find.text('10.1234/ncomms.2024.1987'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Accelerated warming shifts'), findsOneWidget);
  });
}
