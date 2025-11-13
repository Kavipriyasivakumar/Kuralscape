import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/user_stats.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  final UserStats stats = UserStats(
    totalTimeSpent: 245,
    kuralsRead: 67,
    reelsWatched: 34,
    memesCreated: 12,
    blogPostsRead: 8,
    dailyActivity: {
      DateTime(2025, 11, 1): 45,
      DateTime(2025, 11, 2): 30,
      DateTime(2025, 11, 3): 60,
      DateTime(2025, 11, 4): 25,
    },
  );

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F9FA),
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.arrow_back, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Stats & Calendar',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Time spent card
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 48,
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${stats.totalTimeSpent} minutes',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(
                      'Total Time Spent',
                      style: TextStyle(
                        fontSize: 16,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Stats grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.3,
              children: [
                _buildStatCard(
                  '📖 Kurals Read',
                  stats.kuralsRead.toString(),
                  isDark,
                ),
                _buildStatCard(
                  '🎥 Reels Watched',
                  stats.reelsWatched.toString(),
                  isDark,
                ),
                _buildStatCard(
                  '🎨 Memes Created',
                  stats.memesCreated.toString(),
                  isDark,
                ),
                _buildStatCard(
                  '📰 Blogs Read',
                  stats.blogPostsRead.toString(),
                  isDark,
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Activity Calendar',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TableCalendar(
                  firstDay: DateTime.utc(2025, 1, 1),
                  lastDay: DateTime.utc(2025, 12, 31),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) {
                    return isSameDay(_selectedDay, day);
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  calendarStyle: CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: isDark 
                          ? Colors.white.withOpacity(0.3)
                          : Colors.black.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: BoxDecoration(
                      color: isDark ? Colors.white70 : Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    markerDecoration: BoxDecoration(
                      color: isDark ? Colors.white54 : Colors.black38,
                      shape: BoxShape.circle,
                    ),
                  ),
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                  ),
                  eventLoader: (day) {
                    final dateKey = DateTime(day.year, day.month, day.day);
                    return stats.dailyActivity.containsKey(dateKey) ? [1] : [];
                  },
                ),
              ),
            ),
            if (_selectedDay != null) ...[
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Time spent on ${_selectedDay!.day}/${_selectedDay!.month}:',
                        style: const TextStyle(fontSize: 14),
                      ),
                      const Spacer(),
                      Text(
                        '${stats.dailyActivity[DateTime(_selectedDay!.year, _selectedDay!.month, _selectedDay!.day)] ?? 0} min',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),
            // Achievements
            const Text(
              'Achievements',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildAchievement(
              '🏆 First Kural',
              'Read your first Kural',
              true,
              isDark,
            ),
            _buildAchievement(
              '🔥 Week Streak',
              'Active for 7 days in a row',
              true,
              isDark,
            ),
            _buildAchievement(
              '🎨 Meme Master',
              'Create 10 memes',
              stats.memesCreated >= 10,
              isDark,
            ),
            _buildAchievement(
              '📚 Scholar',
              'Read 100 Kurals',
              stats.kuralsRead >= 100,
              isDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievement(String title, String description, bool unlocked, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: unlocked
                ? (isDark ? const Color(0xFF3A3A3A) : const Color(0xFFF0F0F0))
                : Colors.grey.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Text(
            title.split(' ')[0],
            style: TextStyle(
              fontSize: 24,
              color: unlocked ? null : Colors.grey,
            ),
          ),
        ),
        title: Text(
          title.substring(title.indexOf(' ') + 1),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: unlocked ? null : Colors.grey,
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            color: unlocked
                ? (isDark ? Colors.white70 : Colors.black54)
                : Colors.grey,
          ),
        ),
        trailing: unlocked
            ? Icon(Icons.check_circle, color: isDark ? Colors.white70 : Colors.black54)
            : const Icon(Icons.lock, color: Colors.grey),
      ),
    );
  }
}
