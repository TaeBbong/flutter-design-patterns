import 'package:flutter/material.dart';
import '../data/search_api.dart';
import '../subject/search_subject.dart';

/// 옵저버(관찰자) 위젯: Subject의 Stream을 watch하고 UI를 갱신
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late final SearchSubject _subject;
  late final TextEditingController _textCtrl;

  @override
  void initState() {
    super.initState();
    _subject = SearchSubject(api: MockSearchApi());
    _textCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    _subject.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 최소 UI: TextField + (로딩바) + 결과 리스트
    return Scaffold(
      appBar: AppBar(title: const Text('Autocomplete (Stream)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _textCtrl,
              decoration: const InputDecoration(
                hintText: 'Type to search fruits...',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: _subject.addQuery, // <-- Subject로 이벤트 전달
            ),
            const SizedBox(height: 12),

            // 로딩 옵저버
            StreamBuilder<bool>(
              stream: _subject.loadingOut,
              initialData: false,
              builder: (context, snapshot) {
                final loading = snapshot.data ?? false;
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 150),
                  child: loading
                      ? const LinearProgressIndicator(key: ValueKey('loading'))
                      : const SizedBox(height: 4, key: ValueKey('idle')),
                );
              },
            ),
            const SizedBox(height: 8),

            // 결과 옵저버
            Expanded(
              child: StreamBuilder<List<String>>(
                stream: _subject.resultsOut,
                initialData: const [],
                builder: (context, snapshot) {
                  final items = snapshot.data ?? const [];
                  if (items.isEmpty) {
                    return const Center(
                      child: Text('No results'),
                    );
                  }
                  return ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, i) => ListTile(
                      title: Text(items[i]),
                      dense: true,
                      onTap: () {
                        // 최소 예제: 탭 시 검색어에 반영
                        _textCtrl.text = items[i];
                        _subject.addQuery(items[i]);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
