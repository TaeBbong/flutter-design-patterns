import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/mock_search_api.dart';
import '../../domain/search_repository.dart';
import '../bloc/search_bloc.dart';

/// Observer(UI): BlocBuilder/BlocListener가 Subject(Bloc 상태)를 구독
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => SearchRepository(MockSearchApi()),
      child: Builder(builder: (context) {
        final repo = RepositoryProvider.of<SearchRepository>(context);
        return BlocProvider(
          create: (_) => SearchBloc(repo),
          child: const _SearchView(),
        );
      }),
    );
  }
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  late final TextEditingController _textCtrl;

  @override
  void initState() {
    super.initState();
    _textCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SearchBloc>();

    return Scaffold(
      appBar: AppBar(title: const Text('Autocomplete (flutter_bloc)')),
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
              onChanged: (q) => bloc.add(QueryChanged(q)), // 이벤트 발행
            ),
            const SizedBox(height: 12),

            // 상태(Subject)를 구독하는 Observer
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  return switch (state) {
                    SearchInitial() =>
                      const Center(child: Text('Start typing...')),
                    SearchLoadInProgress() => const LinearProgressIndicator(),
                    SearchLoadSuccess(:final items) => items.isEmpty
                        ? const Center(child: Text('No results'))
                        : ListView.separated(
                            itemCount: items.length,
                            separatorBuilder: (_, __) =>
                                const Divider(height: 1),
                            itemBuilder: (context, i) => ListTile(
                              title: Text(items[i]),
                              dense: true,
                              onTap: () {
                                _textCtrl.text = items[i];
                                context
                                    .read<SearchBloc>()
                                    .add(QueryChanged(items[i]));
                              },
                            ),
                          ),
                    SearchLoadFailure() =>
                      const Center(child: Text('Something went wrong')),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
