import 'dart:math';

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
    final delayMs = 300 + _rand.nextInt(500);
    await Future.delayed(Duration(milliseconds: delayMs));

    final q = query.toLowerCase();
    final results =
        _db.where((e) => e.toLowerCase().contains(q)).take(10).toList();
    return results;
  }
}
