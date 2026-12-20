import 'dart:convert';

import '../../../common/platform/export_result.dart';
import '../../../common/platform/file_export.dart';
import '../domain/doi_record.dart';
import '../domain/i_favorites_repository.dart';
import 'data_sources/i_local_doi_data_source.dart';
import 'mappers/stored_doi_mapper.dart';

class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);
  final ILocalDoiDataSource _local;
  @override
  Future<void> save(List<DoiRecord> records) => _local.saveFavorites(records);
  @override
  Future<ExportResult> export(List<DoiRecord> records) => exportFile(
    const JsonEncoder.withIndent('  ')
        .convert(records.map((x) => x.toStored().toJson()).toList()),
  );
}
