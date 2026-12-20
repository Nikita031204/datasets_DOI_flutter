import '../../../common/platform/export_result.dart';
import 'doi_record.dart';

abstract interface class IFavoritesRepository {
  Future<void> save(List<DoiRecord> records);
  Future<ExportResult> export(List<DoiRecord> records);
}
