import '../../domain/doi_record.dart';

abstract interface class ILocalDoiDataSource {
  Future<List<DoiRecord>> readCatalog();
  Future<void> saveCatalog(List<DoiRecord> records);
  Future<List<DoiRecord>> readFavorites();
  Future<void> saveFavorites(List<DoiRecord> records);
  Future<DoiRecord?> readDetail(String doi);
  Future<void> saveDetail(DoiRecord record);
}
