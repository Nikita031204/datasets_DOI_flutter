import 'package:doi_catalog/features/doi/data/data_sources/i_doi_data_source.dart';
import 'package:doi_catalog/features/doi/data/doi_repository.dart';
import 'package:doi_catalog/features/doi/data/dto/doi_dto.dart';

import 'mock_dois.dart';

DoiRepository createTestRepository() => DoiRepository(_FixtureDataSource());

class _FixtureDataSource implements IDoiDataSource {
  final _records = DoiListDto.fromJson(kDoiCatalogJsonApi).data;

  @override
  Future<List<DoiDto>> getDois({String query = ''}) async => _records
      .where(
        (record) =>
            record.id.toLowerCase().contains(query.toLowerCase()) ||
            record.attributes.titles.any(
              (title) =>
                  title.title.toLowerCase().contains(query.toLowerCase()),
            ),
      )
      .toList();

  @override
  Future<DoiDto?> getByDoi(String doi) async =>
      _records.where((record) => record.id == doi).firstOrNull;
}
