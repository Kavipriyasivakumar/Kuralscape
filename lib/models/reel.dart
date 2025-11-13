class Reel {
  final String id;
  final int kuralNumber;
  final String videoUrl;
  final String thumbnailUrl;
  final String category;
  final String theme; // Motivation Monday, Love Friday, etc.
  final Duration duration;
  int likes;
  int comments;
  int shares;
  int views;

  Reel({
    required this.id,
    required this.kuralNumber,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.category,
    required this.theme,
    required this.duration,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.views = 0,
  });
}

class ReelData {
  static List<Reel> getSampleReels() {
    return [
      Reel(
        id: '1',
        kuralNumber: 1,
        videoUrl: 'sample_video_1.mp4',
        thumbnailUrl: 'https://via.placeholder.com/300x500',
        category: 'Virtue',
        theme: 'Motivation Monday',
        duration: const Duration(seconds: 15),
        likes: 1234,
        comments: 89,
        shares: 234,
        views: 5678,
      ),
      Reel(
        id: '2',
        kuralNumber: 133,
        videoUrl: 'sample_video_2.mp4',
        thumbnailUrl: 'https://via.placeholder.com/300x500',
        category: 'Love',
        theme: 'Love Friday',
        duration: const Duration(seconds: 15),
        likes: 2345,
        comments: 156,
        shares: 456,
        views: 8901,
      ),
    ];
  }
}
