import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/network/load_exception.dart';
import '../../../domain/i_doi_repository.dart';
import 'doi_list_state.dart';

class DoiListCubit extends Cubit<DoiListState> {
  DoiListCubit(this._repository) : super(const DoiListLoading(''));

  final IDoiRepository _repository;
  static const _searchDelay = Duration(milliseconds: 350);
  Timer? _searchTimer;
  int _loadId = 0;

  Future<void> load() {
    _searchTimer?.cancel();
    return _load(state.query, ++_loadId);
  }

  void search(String query) {
    _searchTimer?.cancel();
    final loadId = ++_loadId;
    emit(DoiListLoading(query));
    _searchTimer = Timer(_searchDelay, () => _load(query, loadId));
  }

  Future<void> _load(String query, int loadId) async {
    emit(DoiListLoading(query));
    try {
      final records = await _repository.getDois(query: query.trim());
      if (isClosed || loadId != _loadId) return;
      emit(
        records.isEmpty
            ? DoiListNotFound(query)
            : DoiListLoaded(query, records),
      );
    } on LoadException catch (error) {
      if (isClosed || loadId != _loadId) return;
      emit(DoiListError(query, error));
    }
  }

  @override
  Future<void> close() {
    _searchTimer?.cancel();
    ++_loadId;
    return super.close();
  }
}
