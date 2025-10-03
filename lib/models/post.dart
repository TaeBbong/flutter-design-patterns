/// Simple [Post] Model
class Post {
  final int id;
  final String title;
  final String body;
  final bool like;
  const Post(
      {required this.id,
      required this.title,
      required this.body,
      required this.like});

  Post copyWith({String? title, String? body, bool? like}) => Post(
      id: id,
      title: title ?? this.title,
      body: body ?? this.body,
      like: like ?? this.like);
}
