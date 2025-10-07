import 'dart:async';
import '../data/search_api.dart';

/// 옵저버 패턴의 "Subject(관찰 대상)".
/// - 외부에서 들어오는 query 이벤트를 받아(debounce) 최신 검색만 수행
/// - 결과/로딩 상태를 Stream으로 알림
class SearchSubject {
  SearchSubject({
    required this.api,
    this.debounce = const Duration(milliseconds: 300),
  }) {
    _querySub = _queryController.stream.listen(_onQuery);
  }

  final MockSearchApi api;
  final Duration debounce;

  // 입력용(외부에서 add) - 단일 구독으로 충분
  final _queryController = StreamController<String>();

  // 출력용(다수 구독 가능) - 로딩/결과를 여러 Observer가 볼 수 있게 broadcast
  final _resultsController = StreamController<List<String>>.broadcast();
  final _loadingController = StreamController<bool>.broadcast();

  StreamSubscription<String>? _querySub;
  Timer? _debounceTimer;
  int _seq = 0; // 최신 요청 토큰(이전 요청 무시)

  // 외부 노출
  Sink<String> get queryIn => _queryController.sink;
  Stream<List<String>> get resultsOut => _resultsController.stream;
  Stream<bool> get loadingOut => _loadingController.stream;

  // 외부에서 호출 편의
  void addQuery(String q) => queryIn.add(q);

  void _onQuery(String raw) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(debounce, () async {
      final token = ++_seq; // 이 검색의 고유 토큰
      final q = raw.trim();

      if (q.isEmpty) {
        // 빈 검색어: 즉시 초기화
        if (token == _seq) {
          _loadingController.add(false);
          _resultsController.add(const []);
        }
        return;
      }

      _loadingController.add(true);

      try {
        final items = await api.search(q);
        // 가장 최신 토큰만 반영(= switch-to-latest)
        if (token == _seq) {
          _resultsController.add(items);
        }
      } catch (_) {
        // 최소 예제라 에러 스트림은 생략. 필요하면 별도 errorOut 추가.
        if (token == _seq) {
          _resultsController.add(const []);
        }
      } finally {
        if (token == _seq) {
          _loadingController.add(false);
        }
      }
    });
  }

  void dispose() {
    _debounceTimer?.cancel();
    _querySub?.cancel();
    _queryController.close();
    _resultsController.close();
    _loadingController.close();
  }
}
