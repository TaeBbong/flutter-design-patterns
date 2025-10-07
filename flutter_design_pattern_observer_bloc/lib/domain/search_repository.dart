import '../data/mock_search_api.dart';

/// Repository 레이어: 데이터 소스(원격/로컬 등) 은닉
class SearchRepository {
  SearchRepository(this._api);

  final MockSearchApi _api;

  Future<List<String>> search(String query) => _api.search(query);
}
