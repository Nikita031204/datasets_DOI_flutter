import '../domain/doi_record.dart';
import '../domain/i_doi_repository.dart';
import 'data_sources/i_doi_data_source.dart';
import 'mappers/doi_mapper.dart';

class DoiRepository implements IDoiRepository {
  const DoiRepository(this._dataSource);
  final IDoiDataSource _dataSource;

  @override
  Future<List<DoiRecord>> getDois({String query = ''}) async =>
      List.unmodifiable(
        (await _dataSource.getDois(query: query)).map((dto) => dto.toModel()),
      );

  @override
  Future<DoiRecord?> getByDoi(String doi) async =>
      (await _dataSource.getByDoi(doi))?.toModel();
}
