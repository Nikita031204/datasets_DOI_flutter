import '../dto/doi_dto.dart';

abstract interface class IDoiDataSource {
  Future<List<DoiDto>> getDois();
  Future<DoiDto?> getByDoi(String doi);
}
