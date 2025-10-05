import 'dart:math';

/// 실무에선 HTTP 클라이언트를 쓰겠지만, 예제에선 간단한 Mock API.
/// 'query'를 포함(대소문자 무시)하는 항목 몇 개만 반환.
class MockSearchApi {
  static const _db = <String>[
    'Apple',
    'Apricot',
    'Avocado',
    'Banana',
    'Blueberry',
    'Blackberry',
    'Cherry',
    'Coconut',
    'Cranberry',
    'Date',
    'Dragonfruit',
    'Durian',
    'Fig',
    'Grape',
    'Grapefruit',
    'Guava',
    'Kiwi',
    'Lemon',
    'Lime',
    'Lychee',
    'Mango',
    'Melon',
    'Nectarine',
    'Orange',
    'Papaya',
    'Peach',
    'Pear',
    'Plum',
    'Pineapple',
    'Pomegranate',
    'Raspberry',
    'Strawberry',
    'Tangerine',
    'Watermelon',
  ];

  final _rand = Random();

  Future<List<String>> search(String query) async {
    // 네트워크 지연 흉내 (300~800ms)
    final delayMs = 300 + _rand.nextInt(500);
    await Future.delayed(Duration(milliseconds: delayMs));

    final q = query.toLowerCase();
    final results =
        _db.where((e) => e.toLowerCase().contains(q)).take(10).toList();
    return results;
  }
}
