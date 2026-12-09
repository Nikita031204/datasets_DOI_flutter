import 'package:dio/dio.dart';

import '../dto/doi_dto.dart';

class DoiApi {
  const DoiApi(this._dio);
  final Dio _dio;

  Future<DoiListDto> getDois() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/dois',
      queryParameters: {'page[size]': 25, 'sort': '-created'},
    );
    return DoiListDto.fromJson(response.data!);
  }

  Future<DoiDto> getDoi(String doi) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/dois/${Uri.encodeComponent(doi)}',
    );
    return DoiResponseDto.fromJson(response.data!).data;
  }
}
