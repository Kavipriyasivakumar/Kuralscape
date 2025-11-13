class UserStats {
  int totalTimeSpent; // in minutes
  int kuralsRead;
  int reelsWatched;
  int memesCreated;
  int blogPostsRead;
  Map<DateTime, int> dailyActivity; // date -> minutes spent

  UserStats({
    this.totalTimeSpent = 0,
    this.kuralsRead = 0,
    this.reelsWatched = 0,
    this.memesCreated = 0,
    this.blogPostsRead = 0,
    Map<DateTime, int>? dailyActivity,
  }) : dailyActivity = dailyActivity ?? {};

  void addTimeSpent(int minutes) {
    totalTimeSpent += minutes;
    final today = DateTime.now();
    final dateKey = DateTime(today.year, today.month, today.day);
    dailyActivity[dateKey] = (dailyActivity[dateKey] ?? 0) + minutes;
  }
}
