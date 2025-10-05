part of 'search_bloc.dart';

sealed class SearchState {
  const SearchState();
}

class SearchInitial extends SearchState {
  const SearchInitial();
}

class SearchLoadInProgress extends SearchState {
  const SearchLoadInProgress();
}

class SearchLoadSuccess extends SearchState {
  const SearchLoadSuccess(this.items);
  final List<String> items;
}

class SearchLoadFailure extends SearchState {
  const SearchLoadFailure();
}
