class Meme {
  final String id;
  final int kuralNumber;
  final String imageUrl;
  final String caption;
  final String creatorName;
  final DateTime createdAt;
  int likes;
  int comments;
  int shares;

  Meme({
    required this.id,
    required this.kuralNumber,
    required this.imageUrl,
    required this.caption,
    required this.creatorName,
    required this.createdAt,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
  });
}

class MemeData {
  static List<Meme> getSampleMemes() {
    return [
      Meme(
        id: '1',
        kuralNumber: 2,
        imageUrl: 'https://via.placeholder.com/400x400',
        caption: 'When you finally understand the assignment 📚',
        creatorName: 'User123',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        likes: 456,
        comments: 23,
        shares: 67,
      ),
      Meme(
        id: '2',
        kuralNumber: 133,
        imageUrl: 'https://via.placeholder.com/400x400',
        caption: 'Love be like... 💕',
        creatorName: 'GenZPoet',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        likes: 789,
        comments: 45,
        shares: 123,
      ),
    ];
  }
}
