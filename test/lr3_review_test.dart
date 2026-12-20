import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:doi_catalog/common/network/load_exception.dart';
import 'package:doi_catalog/common/widgets/load_error_view.dart';
import 'package:doi_catalog/features/doi/data/api/doi_api.dart';
import 'package:doi_catalog/features/doi/data/data_sources/network_doi_data_source.dart';
import 'package:doi_catalog/features/doi/data/dto/doi_dto.dart';
import 'package:doi_catalog/features/doi/domain/doi_record.dart';
import 'package:doi_catalog/features/doi/domain/i_doi_repository.dart';
import 'package:doi_catalog/features/doi/presentation/bloc/detail/doi_detail_cubit.dart';
import 'package:doi_catalog/features/doi/presentation/bloc/detail/doi_detail_state.dart';
import 'package:doi_catalog/features/doi/presentation/bloc/list/doi_list_cubit.dart';
import 'package:doi_catalog/features/doi/presentation/bloc/list/doi_list_state.dart';
import 'package:doi_catalog/l10n/app_localizations.dart';

void main() {
  const record = DoiRecord(doi: '10.1234/remote-only');

  testWidgets(
    'поиск ждёт паузу и показывает ответ сервера без локального фильтра',
    (tester) async {
      final queries = <String>[];
      final cubit = DoiListCubit(
        _Repository((query) async {
          queries.add(query);
          return [record];
        }),
      );
      addTearDown(cubit.close);
      cubit.search('old');
      await tester.pump(const Duration(milliseconds: 200));
      cubit.search(' ocean ');
      await tester.pump(const Duration(milliseconds: 349));
      expect(queries, isEmpty);
      await tester.pump(const Duration(milliseconds: 1));
      expect(queries, ['ocean']);
      expect((cubit.state as DoiListLoaded).records.single, same(record));
    },
  );

  testWidgets(
    'старый ответ игнорируется уже во время ожидания нового запроса',
    (tester) async {
      final pending = Completer<List<DoiRecord>>();
      final cubit = DoiListCubit(
        _Repository(
          (query) => query.isEmpty ? pending.future : Future.value([record]),
        ),
      );
      addTearDown(cubit.close);
      final initial = cubit.load();
      cubit.search('new');
      pending.complete([]);
      await initial;
      expect(cubit.state, isA<DoiListLoading>());
      expect(cubit.state.query, 'new');
      await tester.pump(const Duration(milliseconds: 350));
      expect(cubit.state, isA<DoiListLoaded>());
    },
  );

  testWidgets('закрытие Cubit отменяет отложенный поиск', (tester) async {
    var calls = 0;
    final cubit = DoiListCubit(
      _Repository((_) async {
        calls++;
        return [];
      }),
    );
    cubit.search('ocean');
    await cubit.close();
    await tester.pump(const Duration(seconds: 1));
    expect(calls, 0);
  });

  test('повтор после ошибки сохраняет текущий поисковый запрос', () async {
    final queries = <String>[];
    final cubit = DoiListCubit(
      _Repository((query) async {
        queries.add(query);
        if (queries.length == 1) throw const TimeoutLoadException();
        return [record];
      }),
    );
    addTearDown(cubit.close);
    cubit.search('ocean');
    await cubit.load();
    expect(cubit.state, isA<DoiListError>());
    await cubit.load();
    expect(queries, ['ocean', 'ocean']);
    expect(cubit.state, isA<DoiListLoaded>());
  });

  test('оба Cubit сохраняют исходный вариант ошибки в состоянии', () async {
    const errors = <LoadException>[
      ConnectionLoadException(),
      TimeoutLoadException(),
      HttpLoadException(500),
      InvalidDataLoadException(),
      CancelledLoadException(),
    ];
    for (final error in errors) {
      final repository = _Repository(
        (_) async => throw error,
        detail: () async => throw error,
      );
      final list = DoiListCubit(repository);
      final detail = DoiDetailCubit(repository, record.doi);
      await list.load();
      await detail.load();
      expect((list.state as DoiListError).error, same(error));
      expect((detail.state as DoiDetailError).error, same(error));
      await list.close();
      await detail.close();
    }
  });

  test(
    'API отправляет поисковый запрос и сортировку релевантности серверу',
    () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://example.test'));
      addTearDown(() => dio.close(force: true));
      RequestOptions? request;
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            request = options;
            handler.resolve(
              Response(
                requestOptions: options,
                data: {'data': []},
                statusCode: 200,
              ),
            );
          },
        ),
      );
      await NetworkDoiDataSource(DoiApi(dio))
          .getDois(query: 'climate AND ocean');
      expect(request!.uri.queryParameters['query'], 'climate AND ocean');
      expect(request!.queryParameters['sort'], 'relevance');
      expect(request!.queryParameters['page[size]'], 25);
    },
  );

  test('неверный тип вложенного поля превращается в ошибку данных', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test'));
    addTearDown(() => dio.close(force: true));
    final malformed = {
      'data': [
        {
          'id': '10.1234/test',
          'attributes': {
            'titles': [
              {'title': 42},
            ],
          },
        },
      ],
    };
    expect(
      () => DoiListDto.fromJson(malformed),
      throwsA(isA<CheckedFromJsonException>()),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(
            Response(requestOptions: options, data: malformed, statusCode: 200),
          );
        },
      ),
    );
    await expectLater(
      NetworkDoiDataSource(DoiApi(dio)).getDois(),
      throwsA(isA<InvalidDataLoadException>()),
    );
  });

  test('ошибка программирования не маскируется как неверный JSON', () async {
    final dio = Dio();
    addTearDown(() => dio.close(force: true));
    await expectLater(
      NetworkDoiDataSource(_BrokenApi(dio)).getDois(),
      throwsA(isA<TypeError>()),
    );
  });

  testWidgets(
    'экран различает соединение, таймаут и HTTP, повтор вызывает обработчик',
    (tester) async {
      var retries = 0;
      final cases = <LoadException, String>{
        const ConnectionLoadException():
            'Нет соединения с сервером. Проверьте подключение к интернету.',
        const TimeoutLoadException():
            'Сервер не ответил вовремя. Попробуйте ещё раз.',
        const HttpLoadException(500): 'Сервер вернул ошибку HTTP 500.',
        const InvalidDataLoadException():
            'Сервер вернул данные в неожиданном формате.',
        const CancelledLoadException(): 'Загрузка отменена.',
      };
      for (final entry in cases.entries) {
        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('ru'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: LoadErrorView(error: entry.key, onRetry: () => retries++),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text(entry.value), findsOneWidget);
        await tester.tap(find.text('Повторить'));
      }
      expect(retries, cases.length);
    },
  );
}

class _Repository implements IDoiRepository {
  _Repository(this.list, {this.detail});
  final Future<List<DoiRecord>> Function(String) list;
  final Future<DoiRecord?> Function()? detail;
  @override
  Future<List<DoiRecord>> getDois({String query = ''}) => list(query);
  @override
  Future<DoiRecord?> getByDoi(String doi) async =>
      detail == null ? null : await detail!();
}

class _BrokenApi extends DoiApi {
  _BrokenApi(super.dio);
  @override
  Future<DoiListDto> getDois({String query = ''}) async {
    final dynamic value = 42;
    return DoiListDto(data: value as List<DoiDto>);
  }
}
