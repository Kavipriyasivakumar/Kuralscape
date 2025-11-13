class StreakManager {
  static final StreakManager _instance = StreakManager._internal();
  factory StreakManager() => _instance;
  StreakManager._internal();

  int currentStreak = 7; // Days
  int longestStreak = 15;
  DateTime lastReadDate = DateTime.now();
  Set<int> completedKurals = {1, 2, 133}; // Sample completed Kurals
  Set<String> completedAthigarams = {}; // Completed chapters

  // Check if user read today
  bool hasReadToday() {
    final today = DateTime.now();
    return lastReadDate.year == today.year &&
        lastReadDate.month == today.month &&
        lastReadDate.day == today.day;
  }

  // Mark Kural as read
  void markKuralAsRead(int kuralNumber) {
    completedKurals.add(kuralNumber);
    final today = DateTime.now();
    
    // Update streak
    if (!hasReadToday()) {
      final yesterday = today.subtract(const Duration(days: 1));
      if (lastReadDate.year == yesterday.year &&
          lastReadDate.month == yesterday.month &&
          lastReadDate.day == yesterday.day) {
        // Continue streak
        currentStreak++;
      } else {
        // Streak broken, restart
        currentStreak = 1;
      }
      lastReadDate = today;
      
      // Update longest streak
      if (currentStreak > longestStreak) {
        longestStreak = currentStreak;
      }
    }
  }

  // Check if Athigaram is completed
  bool isAthigaramCompleted(String athigaram) {
    return completedAthigarams.contains(athigaram);
  }

  // Get completion percentage
  double getCompletionPercentage() {
    return (completedKurals.length / 1330) * 100;
  }
}

// Athigaram (Chapter) data
class Athigaram {
  final String name;
  final String tamilName;
  final int startKural;
  final int endKural;
  final String category;
  final String icon;

  Athigaram({
    required this.name,
    required this.tamilName,
    required this.startKural,
    required this.endKural,
    required this.category,
    required this.icon,
  });

  int get totalKurals => endKural - startKural + 1;
}

class AthigaramData {
  static List<Athigaram> getAllAthigarams() {
    return [
      Athigaram(
        name: 'Praise of God',
        tamilName: 'கடவுள் வாழ்த்து',
        startKural: 1,
        endKural: 10,
        category: 'Virtue',
        icon: '🙏',
      ),
      Athigaram(
        name: 'The Greatness of Rain',
        tamilName: 'வான்சிறப்பு',
        startKural: 11,
        endKural: 20,
        category: 'Virtue',
        icon: '🌧️',
      ),
      Athigaram(
        name: 'The Greatness of Ascetics',
        tamilName: 'நீத்தார் பெருமை',
        startKural: 21,
        endKural: 30,
        category: 'Virtue',
        icon: '🧘',
      ),
      Athigaram(
        name: 'Assertion of Virtue',
        tamilName: 'அறன்வலியுறுத்தல்',
        startKural: 31,
        endKural: 40,
        category: 'Virtue',
        icon: '⚖️',
      ),
      Athigaram(
        name: 'Domestic Life',
        tamilName: 'இல்வாழ்க்கை',
        startKural: 41,
        endKural: 50,
        category: 'Virtue',
        icon: '🏠',
      ),
      Athigaram(
        name: 'The Power of Love',
        tamilName: 'அன்புடைமை',
        startKural: 131,
        endKural: 140,
        category: 'Love',
        icon: '❤️',
      ),
      // Add more as needed
    ];
  }

  static Athigaram? getAthigaramForKural(int kuralNumber) {
    final athigarams = getAllAthigarams();
    for (var athigaram in athigarams) {
      if (kuralNumber >= athigaram.startKural && kuralNumber <= athigaram.endKural) {
        return athigaram;
      }
    }
    return null;
  }
}
