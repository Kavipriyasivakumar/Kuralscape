import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String bio;
  final String profileImageUrl;
  final DateTime joinDate;
  final DateTime lastLoginDate;
  final List<int> favoriteKurals;
  final int currentStreak;
  final int longestStreak;
  final int totalKuralsRead;
  final int totalTimeSpent; // in minutes
  final List<String> achievements;
  final UserPreferences preferences;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.bio,
    required this.profileImageUrl,
    required this.joinDate,
    required this.lastLoginDate,
    required this.favoriteKurals,
    required this.currentStreak,
    required this.longestStreak,
    required this.totalKuralsRead,
    required this.totalTimeSpent,
    required this.achievements,
    required this.preferences,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'bio': bio,
      'profileImageUrl': profileImageUrl,
      'joinDate': Timestamp.fromDate(joinDate),
      'lastLoginDate': Timestamp.fromDate(lastLoginDate),
      'favoriteKurals': favoriteKurals,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'totalKuralsRead': totalKuralsRead,
      'totalTimeSpent': totalTimeSpent,
      'achievements': achievements,
      'preferences': preferences.toMap(),
    };
  }

  // Create from Firestore document
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      bio: map['bio'] ?? '',
      profileImageUrl: map['profileImageUrl'] ?? '',
      joinDate: (map['joinDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      lastLoginDate: (map['lastLoginDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      favoriteKurals: List<int>.from(map['favoriteKurals'] ?? []),
      currentStreak: map['currentStreak'] ?? 0,
      longestStreak: map['longestStreak'] ?? 0,
      totalKuralsRead: map['totalKuralsRead'] ?? 0,
      totalTimeSpent: map['totalTimeSpent'] ?? 0,
      achievements: List<String>.from(map['achievements'] ?? []),
      preferences: UserPreferences.fromMap(map['preferences'] ?? {}),
    );
  }

  // Copy with method for updates
  UserModel copyWith({
    String? name,
    String? bio,
    String? profileImageUrl,
    List<int>? favoriteKurals,
    int? currentStreak,
    int? longestStreak,
    int? totalKuralsRead,
    int? totalTimeSpent,
    List<String>? achievements,
    UserPreferences? preferences,
  }) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      email: email,
      bio: bio ?? this.bio,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      joinDate: joinDate,
      lastLoginDate: DateTime.now(),
      favoriteKurals: favoriteKurals ?? this.favoriteKurals,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      totalKuralsRead: totalKuralsRead ?? this.totalKuralsRead,
      totalTimeSpent: totalTimeSpent ?? this.totalTimeSpent,
      achievements: achievements ?? this.achievements,
      preferences: preferences ?? this.preferences,
    );
  }
}

class UserPreferences {
  final String language; // 'en', 'hi', 'kn', 'ta'
  final String theme; // 'light', 'dark'
  final bool notificationsEnabled;
  final String dailyReminderTime; // '09:00'

  UserPreferences({
    required this.language,
    required this.theme,
    required this.notificationsEnabled,
    required this.dailyReminderTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'language': language,
      'theme': theme,
      'notificationsEnabled': notificationsEnabled,
      'dailyReminderTime': dailyReminderTime,
    };
  }

  factory UserPreferences.fromMap(Map<String, dynamic> map) {
    return UserPreferences(
      language: map['language'] ?? 'en',
      theme: map['theme'] ?? 'light',
      notificationsEnabled: map['notificationsEnabled'] ?? true,
      dailyReminderTime: map['dailyReminderTime'] ?? '09:00',
    );
  }

  UserPreferences copyWith({
    String? language,
    String? theme,
    bool? notificationsEnabled,
    String? dailyReminderTime,
  }) {
    return UserPreferences(
      language: language ?? this.language,
      theme: theme ?? this.theme,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      dailyReminderTime: dailyReminderTime ?? this.dailyReminderTime,
    );
  }
}

// User statistics model
class UserStats {
  final int totalKuralsRead;
  final int totalTimeSpent; // in minutes
  final int currentStreak;
  final int longestStreak;
  final int reelsWatched;
  final int memesCreated;
  final int blogPostsRead;
  final int commentsPosted;
  final int likesReceived;
  final Map<String, int> dailyActivity; // date -> minutes spent
  final List<String> achievements;

  UserStats({
    required this.totalKuralsRead,
    required this.totalTimeSpent,
    required this.currentStreak,
    required this.longestStreak,
    required this.reelsWatched,
    required this.memesCreated,
    required this.blogPostsRead,
    required this.commentsPosted,
    required this.likesReceived,
    required this.dailyActivity,
    required this.achievements,
  });

  Map<String, dynamic> toMap() {
    return {
      'totalKuralsRead': totalKuralsRead,
      'totalTimeSpent': totalTimeSpent,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'reelsWatched': reelsWatched,
      'memesCreated': memesCreated,
      'blogPostsRead': blogPostsRead,
      'commentsPosted': commentsPosted,
      'likesReceived': likesReceived,
      'dailyActivity': dailyActivity,
      'achievements': achievements,
    };
  }

  factory UserStats.fromMap(Map<String, dynamic> map) {
    return UserStats(
      totalKuralsRead: map['totalKuralsRead'] ?? 0,
      totalTimeSpent: map['totalTimeSpent'] ?? 0,
      currentStreak: map['currentStreak'] ?? 0,
      longestStreak: map['longestStreak'] ?? 0,
      reelsWatched: map['reelsWatched'] ?? 0,
      memesCreated: map['memesCreated'] ?? 0,
      blogPostsRead: map['blogPostsRead'] ?? 0,
      commentsPosted: map['commentsPosted'] ?? 0,
      likesReceived: map['likesReceived'] ?? 0,
      dailyActivity: Map<String, int>.from(map['dailyActivity'] ?? {}),
      achievements: List<String>.from(map['achievements'] ?? []),
    );
  }
}