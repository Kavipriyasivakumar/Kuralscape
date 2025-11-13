class NewsBlog {
  final String id;
  final int kuralNumber;
  final String title;
  final String newsContext;
  final String explanation;
  final String imageUrl;
  final DateTime publishDate;
  final String category;
  int likes;
  int comments;
  int shares;

  NewsBlog({
    required this.id,
    required this.kuralNumber,
    required this.title,
    required this.newsContext,
    required this.explanation,
    required this.imageUrl,
    required this.publishDate,
    required this.category,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
  });
}

class NewsBlogData {
  static List<NewsBlog> getSampleBlogs() {
    return [
      NewsBlog(
        id: '1',
        kuralNumber: 311,
        title: 'Climate Activism & Ancient Wisdom',
        newsContext: 'Greta Thunberg\'s Climate Movement',
        explanation: 'Kural 311 speaks about protecting nature and living sustainably. Greta Thunberg\'s activism echoes this ancient wisdom, showing how Thiruvalluvar\'s teachings remain relevant in today\'s climate crisis.',
        imageUrl: 'https://via.placeholder.com/400x300',
        publishDate: DateTime.now().subtract(const Duration(days: 2)),
        category: 'Environment',
        likes: 234,
        comments: 45,
        shares: 89,
      ),
      NewsBlog(
        id: '2',
        kuralNumber: 133,
        title: 'Love in the Digital Age',
        newsContext: 'Social Media & Relationships',
        explanation: 'This Kural about the power of love resonates with how modern relationships navigate digital boundaries. True love transcends all barriers, even virtual ones.',
        imageUrl: 'https://via.placeholder.com/400x300',
        publishDate: DateTime.now().subtract(const Duration(days: 5)),
        category: 'Relationships',
        likes: 567,
        comments: 123,
        shares: 234,
      ),
    ];
  }
}
