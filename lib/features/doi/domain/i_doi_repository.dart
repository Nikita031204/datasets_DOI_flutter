import 'doi_record.dart';

abstract interface class IDoiRepository {
  Future<List<DoiRecord>> getDois();

  Future<DoiRecord?> getByDoi(String doi);
}
