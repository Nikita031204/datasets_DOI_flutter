# Каталог DOI · ЛР3 «Сеть»

Flutter-приложение получает научные записи из DataCite API. Список и экран подробностей выполняют отдельные HTTP-запросы. Поиск работает по названию и DOI среди загруженных записей.

## Требования и пример курса

Работа продолжает ЛР2. Источник и доменная модель каталога сохранены. Для сетевого слоя использована структура из задания ЛР3 и примера `l3-network`.

- [ЛР3 «Сеть»](https://effectiveland.notion.site/3c9c8889e4c881eaa243fe2f64cd72ea).
- [Лекция вместо ПЗ3](https://effectiveland.notion.site/3c9c8889e4c881efafe0e9dc68fa9e9f).
- [Сетевой пример преподавателя](https://github.com/safronov-a1exander/pokedex-flutter/tree/l3-network).
- [Документация DataCite](https://support.datacite.org/docs/api).

## Запуск

Проверено на Flutter 3.47.9 и Dart 3.13.7.

```sh
flutter pub get
dart run build_runner build
flutter gen-l10n
flutter run -d chrome --no-web-resources-cdn
```

Базовый адрес настроен один раз в `DioClient`. Для другого сервера его можно передать при запуске.

```sh
flutter run -d chrome --no-web-resources-cdn --dart-define=API_BASE_URL=https://api.datacite.org
flutter run -d windows
```

Для Windows нужна Visual Studio 2022 с компонентом Desktop development with C++. Android использует разрешение INTERNET в основном манифесте.

## Архитектура

```text
Dio → DoiApi → NetworkDoiDataSource → DoiRepository → Cubit → экран
```

| Путь | Ответственность |
| --- | --- |
| `lib/common/network/dio_client.dart` | Один Dio, адрес сервера, таймауты и логирование в debug |
| `lib/common/network/load_exception.dart` | Ошибки загрузки, независимые от Dio |
| `lib/features/doi/data/api/doi_api.dart` | Запросы списка и одной записи, возврат DTO |
| `lib/features/doi/data/dto/doi_dto.dart` | DTO с `json_serializable` |
| `lib/features/doi/data/dto/doi_dto.g.dart` | Сгенерированный разбор JSON, хранится в Git |
| `lib/features/doi/data/data_sources/` | Контракт датасорса и преобразование ошибок транспорта |
| `lib/features/doi/data/mappers/doi_mapper.dart` | Преобразование DTO в доменные объекты |
| `lib/features/doi/data/doi_repository.dart` | Реализация `IDoiRepository` через датасорс |
| `lib/features/doi/domain/` | Модель и интерфейс, используемые экранами и Cubit |
| `lib/features/doi/presentation/` | Состояния, Cubit, экраны и форматирование |
| `test/fixtures/` | Фикстуры для существующих проверок |

Зависимости собираются в `app.dart`. Cubit и виджеты получают доменные модели. Ошибка соединения приводит к состоянию ошибки, HTTP 404 детали — к состоянию отсутствия записи. После асинхронных операций Cubit проверяют закрытие и актуальность загрузки.

## Сценарий проверки

1. Открыть приложение. После индикатора загрузки появляется 25 записей из сети.
2. Открыть карточку. В Network появляется отдельный запрос `/dois/<doi>`.
3. Вернуться, включить Offline в DevTools и нажать обновление. Появляется сообщение с кнопкой «Повторить».
4. Выключить Offline и нажать «Повторить». Список загружается снова.
5. Ввести заведомо отсутствующий запрос. Появляется пустое состояние.
6. Открыть деталь и сразу вернуться. Закрытый Cubit игнорирует пришедший ответ.
7. Переключить тему и язык. Настройки применяются к списку и деталям.

## Скриншоты

| Список из сети | Деталь |
| --- | --- |
| ![Список](docs/screenshots/lr3/list.png) | ![Деталь](docs/screenshots/lr3/detail.png) |

| Ошибка с повтором | Запрос к DataCite в Chrome DevTools |
| --- | --- |
| ![Ошибка](docs/screenshots/lr3/error.png) | ![Network](docs/screenshots/lr3/network.png) |

## Проверки

```sh
flutter analyze --no-pub
flutter test --no-pub
flutter build web --no-pub --no-web-resources-cdn
flutter build windows --no-pub
```

Анализатор и 7 существующих проверок проходят. В Chrome проверены живые запросы списка и детали, ошибка без сети, повтор и пустой результат. Моки находятся в тестовых фикстурах.

## Известные ограничения

Список загружает первую страницу из 25 записей. Поиск выполняется локально по этой странице. Подгрузка следующих страниц и предварительная параллельная загрузка связанных записей относятся к желательным пунктам ЛР3 и в эту версию не включены. Конкретный DOI из старых моков может отсутствовать на реальном сервере.
