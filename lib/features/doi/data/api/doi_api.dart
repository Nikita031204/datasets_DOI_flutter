import 'package:dio/dio.dart';

import '../dto/doi_dto.dart';

class DoiApi {
  const DoiApi(this._dio);
  final Dio _dio;

  Future<DoiListDto> getDois({String query = ''}) async {
    final response = await _dio.get<Object?>(
      '/dois',
      queryParameters: {
        'page[size]': 25,
        'sort': query.isEmpty ? '-created' : 'relevance',
        if (query.isNotEmpty) 'query': query,
      },
    );
    return DoiListDto.fromJson(_object(response.data));
  }

  Future<DoiDto> getDoi(String doi) async {
    final response = await _dio.get<Object?>(
      '/dois/${Uri.encodeComponent(doi)}',
    );
    return DoiResponseDto.fromJson(_object(response.data)).data;
  }

  Map<String, dynamic> _object(Object? data) {
    if (data is! Map<String, dynamic>) throw const FormatException();
    return data;
  }
}
