import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../../common/network/load_exception.dart';
import '../api/doi_api.dart';
import '../dto/doi_dto.dart';
import 'i_doi_data_source.dart';

class NetworkDoiDataSource implements IDoiDataSource {
  const NetworkDoiDataSource(this._api);
  final DoiApi _api;

  @override
  Future<List<DoiDto>> getDois({String query = ''}) =>
      _load(() async => (await _api.getDois(query: query)).data);

  @override
  Future<DoiDto?> getByDoi(String doi) async {
    try {
      return await _load(() => _api.getDoi(doi));
    } on HttpLoadException catch (error) {
      if (error.statusCode == 404) return null;
      rethrow;
    }
  }

  Future<T> _load<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw switch (error.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout => const TimeoutLoadException(),
        DioExceptionType.badResponse => HttpLoadException(
          error.response?.statusCode,
        ),
        DioExceptionType.cancel => const CancelledLoadException(),
        _ => const ConnectionLoadException(),
      };
    } on FormatException {
      throw const InvalidDataLoadException();
    } on CheckedFromJsonException {
      throw const InvalidDataLoadException();
    }
  }
}
