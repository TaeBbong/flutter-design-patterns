import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/post.dart';

class PostListNotifier extends StateNotifier<List<Post>> {
  PostListNotifier()
      : super(const [
          Post(
              id: 1,
              title: 'Hello Riverpod',
              body: 'Observer pattern demo',
              like: false),
          Post(
              id: 2,
              title: 'Edit me!',
              body: 'Tap and edit on detail page',
              like: false),
        ]);

  void updatePost(int id, {String? title, String? body}) {
    state = [
      for (final p in state)
        if (p.id == id) p.copyWith(title: title, body: body) else p
    ];
  }
}
