import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/platform/export_result.dart';
import '../../../domain/i_favorites_repository.dart';
import '../../../domain/doi_record.dart';

class FavoritesState {
  FavoritesState(List<DoiRecord> records, {this.result, this.busy = false})
    : records = List.unmodifiable(records);
  final List<DoiRecord> records;
  final ExportResult? result;
  final bool busy;
  bool contains(String doi) => records.any((x) => x.doi == doi);
}

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repository, List<DoiRecord> initial)
    : super(FavoritesState(initial));
  final IFavoritesRepository _repository;
  Future<void> toggle(DoiRecord record) async {
    if (state.busy) return;
    final previous = state.records;
    final next = state.contains(record.doi)
        ? previous.where((x) => x.doi != record.doi).toList()
        : [...previous, record];
    emit(FavoritesState(previous, busy: true));
    try {
      await _repository.save(next);
      if (!isClosed) emit(FavoritesState(next));
    } on Object {
      if (!isClosed) {
        emit(FavoritesState(previous, result: const ExportFailed()));
      }
    }
  }

  Future<void> export() async {
    if (state.busy) return;
    final records = state.records;
    emit(FavoritesState(records, busy: true));
    final result = await _repository.export(records);
    if (!isClosed) emit(FavoritesState(records, result: result));
  }
}
