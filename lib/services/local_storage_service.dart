import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  factory LocalStorageService() => _instance;
  LocalStorageService._internal();

  SharedPreferences? _prefs;

  // Initialize SharedPreferences
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // ==================== USER PREFERENCES ====================

  // Save theme preference
  Future<void> saveTheme(String theme) async {
    await init();
    await _prefs!.setString('theme', theme);
  }

  // Get theme preference
  String getTheme() {
    return _prefs?.getString('theme') ?? 'light';
  }

  // Save language preference
  Future<void> saveLanguage(String language) async {
    await init();
    await _prefs!.setString('language', language);
  }

  // Get language preference
  String getLanguage() {
    return _prefs?.getString('language') ?? 'en';
  }

  // Save notification settings
  Future<void> saveNotificationSettings(bool enabled) async {
    await init();
    await _prefs!.setBool('notifications_enabled', enabled);
  }

  // Get notification settings
  bool getNotificationSettings() {
    return _prefs?.getBool('notifications_enabled') ?? true;
  }

  // ==================== USER SESSION ====================

  // Save user login state
  Future<void> saveLoginState(bool isLoggedIn) async {
    await init();
    await _prefs!.setBool('is_logged_in', isLoggedIn);
  }

  // Get user login state
  bool getLoginState() {
    return _prefs?.getBool('is_logged_in') ?? false;
  }

  // Save user ID
  Future<void> saveUserId(String userId) async {
    await init();
    await _prefs!.setString('user_id', userId);
  }

  // Get user ID
  String? getUserId() {
    return _prefs?.getString('user_id');
  }

  // Clear user session
  Future<void> clearUserSession() async {
    await init();
    await _prefs!.remove('is_logged_in');
    await _prefs!.remove('user_id');
  }

  // ==================== OFFLINE DATA CACHE ====================

  // Save favorites list for offline access
  Future<void> saveFavorites(List<int> favorites) async {
    await init();
    await _prefs!.setStringList('favorites', favorites.map((e) => e.toString()).toList());
  }

  // Get cached favorites
  List<int> getCachedFavorites() {
    final stringList = _prefs?.getStringList('favorites') ?? [];
    return stringList.map((e) => int.tryParse(e) ?? 0).toList();
  }

  // Save user stats for offline access
  Future<void> saveUserStats(Map<String, dynamic> stats) async {
    await init();
    await _prefs!.setString('user_stats', jsonEncode(stats));
  }

  // Get cached user stats
  Map<String, dynamic> getCachedUserStats() {
    final statsString = _prefs?.getString('user_stats');
    if (statsString != null) {
      try {
        return jsonDecode(statsString);
      } catch (e) {
        return {};
      }
    }
    return {};
  }

  // ==================== APP SETTINGS ====================

  // Save first launch flag
  Future<void> setFirstLaunch(bool isFirst) async {
    await init();
    await _prefs!.setBool('first_launch', isFirst);
  }

  // Check if first launch
  bool isFirstLaunch() {
    return _prefs?.getBool('first_launch') ?? true;
  }

  // Save last sync time
  Future<void> saveLastSyncTime(DateTime time) async {
    await init();
    await _prefs!.setString('last_sync_time', time.toIso8601String());
  }

  // Get last sync time
  DateTime? getLastSyncTime() {
    final timeString = _prefs?.getString('last_sync_time');
    if (timeString != null) {
      try {
        return DateTime.parse(timeString);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  // ==================== READING PROGRESS ====================

  // Save reading progress
  Future<void> saveReadingProgress(Map<String, dynamic> progress) async {
    await init();
    await _prefs!.setString('reading_progress', jsonEncode(progress));
  }

  // Get reading progress
  Map<String, dynamic> getReadingProgress() {
    final progressString = _prefs?.getString('reading_progress');
    if (progressString != null) {
      try {
        return jsonDecode(progressString);
      } catch (e) {
        return {};
      }
    }
    return {};
  }

  // Save completed Kurals
  Future<void> saveCompletedKurals(Set<int> completedKurals) async {
    await init();
    await _prefs!.setStringList(
      'completed_kurals',
      completedKurals.map((e) => e.toString()).toList(),
    );
  }

  // Get completed Kurals
  Set<int> getCompletedKurals() {
    final stringList = _prefs?.getStringList('completed_kurals') ?? [];
    return stringList.map((e) => int.tryParse(e) ?? 0).toSet();
  }

  // ==================== STREAK DATA ====================

  // Save streak data
  Future<void> saveStreakData({
    required int currentStreak,
    required int longestStreak,
    required DateTime lastReadDate,
  }) async {
    await init();
    await _prefs!.setInt('current_streak', currentStreak);
    await _prefs!.setInt('longest_streak', longestStreak);
    await _prefs!.setString('last_read_date', lastReadDate.toIso8601String());
  }

  // Get streak data
  Map<String, dynamic> getStreakData() {
    final currentStreak = _prefs?.getInt('current_streak') ?? 0;
    final longestStreak = _prefs?.getInt('longest_streak') ?? 0;
    final lastReadDateString = _prefs?.getString('last_read_date');
    
    DateTime lastReadDate = DateTime.now();
    if (lastReadDateString != null) {
      try {
        lastReadDate = DateTime.parse(lastReadDateString);
      } catch (e) {
        lastReadDate = DateTime.now();
      }
    }

    return {
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'lastReadDate': lastReadDate,
    };
  }

  // ==================== DAILY ACTIVITY ====================

  // Save daily activity
  Future<void> saveDailyActivity(Map<String, int> activity) async {
    await init();
    await _prefs!.setString('daily_activity', jsonEncode(activity));
  }

  // Get daily activity
  Map<String, int> getDailyActivity() {
    final activityString = _prefs?.getString('daily_activity');
    if (activityString != null) {
      try {
        final decoded = jsonDecode(activityString);
        return Map<String, int>.from(decoded);
      } catch (e) {
        return {};
      }
    }
    return {};
  }

  // Add today's activity
  Future<void> addTodayActivity(int minutes) async {
    final today = DateTime.now().toIso8601String().split('T')[0]; // YYYY-MM-DD
    final activity = getDailyActivity();
    activity[today] = (activity[today] ?? 0) + minutes;
    await saveDailyActivity(activity);
  }

  // ==================== CACHE MANAGEMENT ====================

  // Clear all cache
  Future<void> clearCache() async {
    await init();
    await _prefs!.remove('user_stats');
    await _prefs!.remove('reading_progress');
    await _prefs!.remove('daily_activity');
  }

  // Clear all data (for logout)
  Future<void> clearAllData() async {
    await init();
    await _prefs!.clear();
  }

  // ==================== BACKUP & RESTORE ====================

  // Export all data
  Map<String, dynamic> exportAllData() {
    if (_prefs == null) return {};
    
    final keys = _prefs!.getKeys();
    Map<String, dynamic> data = {};
    
    for (String key in keys) {
      final value = _prefs!.get(key);
      data[key] = value;
    }
    
    return data;
  }

  // Import data
  Future<void> importData(Map<String, dynamic> data) async {
    await init();
    
    for (String key in data.keys) {
      final value = data[key];
      
      if (value is String) {
        await _prefs!.setString(key, value);
      } else if (value is int) {
        await _prefs!.setInt(key, value);
      } else if (value is bool) {
        await _prefs!.setBool(key, value);
      } else if (value is double) {
        await _prefs!.setDouble(key, value);
      } else if (value is List<String>) {
        await _prefs!.setStringList(key, value);
      }
    }
  }
}