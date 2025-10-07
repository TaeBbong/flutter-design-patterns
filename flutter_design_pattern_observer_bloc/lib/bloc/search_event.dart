part of 'search_bloc.dart';

sealed class SearchEvent {
  const SearchEvent();
}

class QueryChanged extends SearchEvent {
  const QueryChanged(this.query);
  final String query;
}
