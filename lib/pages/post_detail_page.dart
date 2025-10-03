import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/observers/post_observer.dart';

class PostDetailPage extends ConsumerStatefulWidget {
  final int postId;
  const PostDetailPage({super.key, required this.postId});

  @override
  ConsumerState<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends ConsumerState<PostDetailPage> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _bodyCtrl;

  @override
  void initState() {
    super.initState();
    final post = ref.read(postByIdProvider(widget.postId));
    _titleCtrl = TextEditingController(text: post?.title ?? '');
    _bodyCtrl = TextEditingController(text: post?.body ?? '');
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 상세 화면도 동일한 상태를 구독 중 → 외부 변경에도 반응 가능
    final post = ref.watch(postByIdProvider(widget.postId));

    if (post == null) {
      return const Scaffold(body: Center(child: Text('Post not found')));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Edit #${post.id}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              // 상태 소스(Subject)를 갱신 → 모든 옵저버(목록/상세)가 즉시 반영
              ref.read(postListProvider.notifier).updatePost(post.id,
                  title: _titleCtrl.text, body: _bodyCtrl.text);

              Navigator.pop(context); // 뒤로 가면 메인 목록이 이미 업데이트되어 있음
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _bodyCtrl,
            minLines: 3,
            maxLines: 5,
            decoration: const InputDecoration(labelText: 'Body'),
          ),
          const SizedBox(height: 12),
          // 현재 구독 중인 값(=실시간 미리보기)
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Preview title: ${_titleCtrl.text}'),
          ),
        ]),
      ),
    );
  }
}
