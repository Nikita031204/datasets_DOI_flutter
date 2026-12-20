import 'loaded_data.dart';
import 'doi_record.dart';

abstract interface class IDoiRepository {
  Future<LoadedData<List<DoiRecord>>> getDois();

  Future<LoadedData<DoiRecord?>> getByDoi(String doi);
}
