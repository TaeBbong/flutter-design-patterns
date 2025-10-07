import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stream_transform/stream_transform.dart';

import '../domain/search_repository.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc(this._repo, {Duration? debounce})
      : _debounce = debounce ?? const Duration(milliseconds: 300),
        super(const SearchInitial()) {
    on<QueryChanged>(_onQueryChanged, transformer: _debounceSwitch());
  }

  final SearchRepository _repo;
  final Duration _debounce;

  /// EventTransformer:
  ///   events.debounce(_debounce).switchMap(mapper)
  EventTransformer<QueryChanged> _debounceSwitch() {
    return (events, mapper) => events
        .debounce(_debounce)
        .switchMap(mapper); // 이전 진행 중 태스크 취소, 최신 것만 유지
  }

  Future<void> _onQueryChanged(
    QueryChanged event,
    Emitter<SearchState> emit,
  ) async {
    final q = event.query.trim();

    if (q.isEmpty) {
      emit(const SearchInitial());
      return;
    }

    emit(const SearchLoadInProgress());

    try {
      final items = await _repo.search(q);
      emit(SearchLoadSuccess(items));
    } catch (_) {
      emit(const SearchLoadFailure());
    }
  }
}
