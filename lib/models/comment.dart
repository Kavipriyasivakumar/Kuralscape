class Comment {
  final String id;
  final String userName;
  final String userAvatar;
  final String text;
  final DateTime timestamp;
  int likes;

  Comment({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.text,
    required this.timestamp,
    this.likes = 0,
  });
}
