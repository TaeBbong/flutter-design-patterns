import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/observers/post_observer.dart';
import 'post_detail_page.dart';

class PostListPage extends ConsumerWidget {
  const PostListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch = 상태 구독 → 상태가 바뀌면 이 위젯이 자동으로 재빌드됨
    final posts = ref.watch(postListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: ListView.separated(
        itemCount: posts.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final p = posts[i];
          return ListTile(
            title: Text(p.title),
            subtitle: Text(
              p.body,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PostDetailPage(postId: p.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
