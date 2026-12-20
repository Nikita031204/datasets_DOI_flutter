import '../../../common/network/load_exception.dart';
import '../domain/doi_record.dart';
import '../domain/i_doi_repository.dart';
import '../domain/loaded_data.dart';
import 'data_sources/i_doi_data_source.dart';
import 'data_sources/i_local_doi_data_source.dart';
import 'mappers/doi_mapper.dart';

class DoiRepository implements IDoiRepository {
  const DoiRepository(this._dataSource, this._local);
  final IDoiDataSource _dataSource;
  final ILocalDoiDataSource _local;

  @override
  Future<LoadedData<List<DoiRecord>>> getDois() async {
    try {
      final records = (await _dataSource.getDois())
          .map((x) => x.toModel())
          .toList();
      try {
        await _local.saveCatalog(records);
      } on Object {
        return LoadedData(List.unmodifiable(records));
      }
      return LoadedData(List.unmodifiable(records));
    } on ConnectionLoadException {
      return _cachedCatalog();
    } on TimeoutLoadException {
      return _cachedCatalog();
    }
  }

  Future<LoadedData<List<DoiRecord>>> _cachedCatalog() async {
    final records = await _local.readCatalog();
    if (records.isEmpty) throw const ConnectionLoadException();
    return LoadedData(List.unmodifiable(records), fromCache: true);
  }

  @override
  Future<LoadedData<DoiRecord?>> getByDoi(String doi) async {
    try {
      final record = (await _dataSource.getByDoi(doi))?.toModel();
      if (record != null) {
        try {
          await _local.saveDetail(record);
        } on Object {
          return LoadedData(record);
        }
      }
      return LoadedData(record);
    } on ConnectionLoadException {
      return _cachedDetail(doi);
    } on TimeoutLoadException {
      return _cachedDetail(doi);
    }
  }

  Future<LoadedData<DoiRecord?>> _cachedDetail(String doi) async {
    final record = await _local.readDetail(doi);
    if (record == null) throw const ConnectionLoadException();
    return LoadedData(record, fromCache: true);
  }
}
