import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/post.dart';
import '../providers/post_list_notifier.dart';

/// 게시물 목록 Provider (모든 화면이 이 "하나의 상태"를 구독)
final postListProvider =
    StateNotifierProvider<PostListNotifier, List<Post>>((ref) {
  return PostListNotifier();
});

/// 개별 게시물 Provider (목록 상태에서 파생 = 또 다른 옵저버)
final postByIdProvider = Provider.family<Post?, int>((ref, id) {
  final posts = ref.watch(postListProvider);
  return posts.where((p) => p.id == id).isNotEmpty
      ? posts.firstWhere((p) => p.id == id)
      : null;
});
