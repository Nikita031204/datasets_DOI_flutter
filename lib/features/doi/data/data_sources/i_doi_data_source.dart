import '../dto/doi_dto.dart';

abstract interface class IDoiDataSource {
  Future<List<DoiDto>> getDois({String query = ''});
  Future<DoiDto?> getByDoi(String doi);
}
