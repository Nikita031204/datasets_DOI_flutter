import 'doi_record.dart';

abstract interface class IDoiRepository {
  Future<List<DoiRecord>> getDois({String query = ''});

  Future<DoiRecord?> getByDoi(String doi);
}
