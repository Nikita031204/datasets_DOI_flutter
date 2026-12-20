import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/doi_record.dart';
import '../dto/stored_doi_dto.dart';
import '../mappers/stored_doi_mapper.dart';
import 'i_local_doi_data_source.dart';

class LocalDoiDataSource implements ILocalDoiDataSource {
  LocalDoiDataSource(this._preferences);
  final SharedPreferencesAsync _preferences;
  static const _catalogKey = 'doi.catalog';
  static const _favoritesKey = 'doi.favorites';
  static const _detailsKey = 'doi.details';

  Future<List<DoiRecord>> _read(String key) async {
    try {
      final value = await _preferences.getString(key);
      if (value == null) return const [];
      return (jsonDecode(value) as List)
          .map(
            (x) => StoredDoiDto.fromJson(x as Map<String, dynamic>).toModel(),
          )
          .toList();
    } on Object {
      return const [];
    }
  }

  Future<void> _write(String key, List<DoiRecord> records) =>
      _preferences.setString(
        key,
        jsonEncode(records.map((x) => x.toStored().toJson()).toList()),
      );
  @override
  Future<List<DoiRecord>> readCatalog() => _read(_catalogKey);
  @override
  Future<void> saveCatalog(List<DoiRecord> records) =>
      _write(_catalogKey, records);
  @override
  Future<List<DoiRecord>> readFavorites() => _read(_favoritesKey);
  @override
  Future<void> saveFavorites(List<DoiRecord> records) =>
      _write(_favoritesKey, records);
  @override
  Future<DoiRecord?> readDetail(String doi) async => [
    ...await _read(_detailsKey),
    ...await readFavorites(),
    ...await readCatalog(),
  ].where((x) => x.doi == doi).firstOrNull;
  @override
  Future<void> saveDetail(DoiRecord record) async {
    final records = await _read(_detailsKey);
    await _write(
      _detailsKey,
      [record, ...records.where((x) => x.doi != record.doi)].take(100).toList(),
    );
  }
}
