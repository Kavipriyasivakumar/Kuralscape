import 'package:flutter/material.dart';
import '../models/kural.dart';
import '../models/comment.dart';
import '../services/database_service.dart';
import '../services/local_storage_service.dart';

class KuralProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  final LocalStorageService _localStorageService = LocalStorageService();

  List<int> _favorites = [];
  Map<int, bool> _likedKurals = {};
  Map<int, Map<String, int>> _kuralStats = {};
  Set<int> _completedKurals = {};
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<int> get favorites => _favorites;
  Map<int, bool> get likedKurals => _likedKurals;
  Map<int, Map<String, int>> get kuralStats => _kuralStats;
  Set<int> get completedKurals => _completedKurals;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Initialize provider
  Future<void> initialize() async {
    _setLoading(true);
    
    try {
      // Load cached data first for offline support
      _loadCachedData();
      
      // Then sync with server if online
      await _syncWithServer();
    } catch (e) {
      _setError('Failed to initialize: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  // ==================== FAVORITES OPERATIONS ====================

  // Toggle favorite
  Future<void> toggleFavorite(int kuralNumber) async {
    try {
      final isFav = _favorites.contains(kuralNumber);
      
      if (isFav) {
        _favorites.remove(kuralNumber);
        await _databaseService.removeFromFavorites(kuralNumber);
      } else {
        _favorites.add(kuralNumber);
        await _databaseService.addToFavorites(kuralNumber);
      }
      
      // Cache locally
      await _localStorageService.saveFavorites(_favorites);
      notifyListeners();
    } catch (e) {
      _setError('Failed to update favorites: ${e.toString()}');
    }
  }

  // Check if Kural is favorite
  bool isFavorite(int kuralNumber) {
    return _favorites.contains(kuralNumber);
  }

  // Get favorite Kurals
  List<Kural> getFavoriteKurals() {
    final allKurals = KuralData.getSampleKurals();
    return allKurals.where((kural) => _favorites.contains(kural.number)).toList();
  }

  // ==================== LIKE OPERATIONS ====================

  // Toggle like
  Future<void> toggleLike(int kuralNumber) async {
    try {
      final isLiked = _likedKurals[kuralNumber] ?? false;
      
      // Optimistic update
      _likedKurals[kuralNumber] = !isLiked;
      
      // Update stats optimistically
      if (_kuralStats[kuralNumber] != null) {
        final currentLikes = _kuralStats[kuralNumber]!['likes'] ?? 0;
        _kuralStats[kuralNumber]!['likes'] = isLiked ? currentLikes - 1 : currentLikes + 1;
      }
      
      notifyListeners();
      
      // Update server
      await _databaseService.toggleKuralLike(kuralNumber);
      
      // Refresh stats from server
      await _loadKuralStats(kuralNumber);
    } catch (e) {
      // Revert optimistic update on error
      _likedKurals[kuralNumber] = !(_likedKurals[kuralNumber] ?? false);
      notifyListeners();
      _setError('Failed to update like: ${e.toString()}');
    }
  }

  // Check if Kural is liked
  bool isLiked(int kuralNumber) {
    return _likedKurals[kuralNumber] ?? false;
  }

  // ==================== STATS OPERATIONS ====================

  // Get Kural stats
  Map<String, int> getKuralStats(int kuralNumber) {
    return _kuralStats[kuralNumber] ?? {'likes': 0, 'comments': 0, 'shares': 0};
  }

  // Load Kural stats
  Future<void> _loadKuralStats(int kuralNumber) async {
    try {
      final stats = await _databaseService.getKuralStats(kuralNumber);
      _kuralStats[kuralNumber] = stats;
      notifyListeners();
    } catch (e) {
      // Fail silently for stats
    }
  }

  // Increment share count
  Future<void> incrementShareCount(int kuralNumber) async {
    try {
      // Optimistic update
      if (_kuralStats[kuralNumber] != null) {
        _kuralStats[kuralNumber]!['shares'] = (_kuralStats[kuralNumber]!['shares'] ?? 0) + 1;
        notifyListeners();
      }
      
      // Update server
      await _databaseService.incrementShareCount(kuralNumber);
      
      // Refresh stats
      await _loadKuralStats(kuralNumber);
    } catch (e) {
      _setError('Failed to update share count: ${e.toString()}');
    }
  }

  // ==================== COMMENTS OPERATIONS ====================

  // Add comment
  Future<void> addComment(int kuralNumber, String text) async {
    try {
      await _databaseService.addComment(kuralNumber, text);
      
      // Update comment count optimistically
      if (_kuralStats[kuralNumber] != null) {
        _kuralStats[kuralNumber]!['comments'] = (_kuralStats[kuralNumber]!['comments'] ?? 0) + 1;
        notifyListeners();
      }
      
      // Refresh stats
      await _loadKuralStats(kuralNumber);
    } catch (e) {
      _setError('Failed to add comment: ${e.toString()}');
    }
  }

  // Get comments stream
  Stream<List<Comment>> getCommentsStream(int kuralNumber) {
    return _databaseService.getKuralComments(kuralNumber);
  }

  // ==================== READING PROGRESS ====================

  // Mark Kural as read
  Future<void> markAsRead(int kuralNumber) async {
    if (!_completedKurals.contains(kuralNumber)) {
      _completedKurals.add(kuralNumber);
      
      // Save locally
      await _localStorageService.saveCompletedKurals(_completedKurals);
      
      // Update server stats
      await _databaseService.updateUserStats(kuralsRead: 1);
      
      notifyListeners();
    }
  }

  // Check if Kural is read
  bool isRead(int kuralNumber) {
    return _completedKurals.contains(kuralNumber);
  }

  // Get reading progress percentage
  double getReadingProgress() {
    final totalKurals = 1330; // Total Kurals in Thirukkural
    return (_completedKurals.length / totalKurals) * 100;
  }

  // ==================== SEARCH & FILTER ====================

  // Search Kurals
  List<Kural> searchKurals(String query) {
    if (query.isEmpty) return KuralData.getSampleKurals();
    
    final allKurals = KuralData.getSampleKurals();
    final lowerQuery = query.toLowerCase();
    
    return allKurals.where((kural) {
      return kural.tamil.toLowerCase().contains(lowerQuery) ||
             kural.english.toLowerCase().contains(lowerQuery) ||
             kural.hindi.toLowerCase().contains(lowerQuery) ||
             kural.kannada.toLowerCase().contains(lowerQuery) ||
             kural.category.toLowerCase().contains(lowerQuery) ||
             kural.chapter.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  // Filter by category
  List<Kural> getKuralsByCategory(String category) {
    return KuralData.getKuralsByCategory(category);
  }

  // Get random Kural
  Kural getRandomKural() {
    return KuralData.getRandomKural();
  }

  // Get Kural of the day
  Kural getKuralOfTheDay() {
    return KuralData.getKuralOfTheDay();
  }

  // ==================== DATA SYNC ====================

  // Load cached data
  void _loadCachedData() {
    _favorites = _localStorageService.getCachedFavorites();
    _completedKurals = _localStorageService.getCompletedKurals();
  }

  // Sync with server
  Future<void> _syncWithServer() async {
    try {
      // Load user's like status for visible Kurals
      final sampleKurals = KuralData.getSampleKurals();
      for (final kural in sampleKurals) {
        final isLiked = await _databaseService.isKuralLiked(kural.number);
        _likedKurals[kural.number] = isLiked;
        
        // Load stats
        await _loadKuralStats(kural.number);
      }
      
      notifyListeners();
    } catch (e) {
      // Fail silently for sync
    }
  }

  // Refresh all data
  Future<void> refreshData() async {
    await _syncWithServer();
  }

  // ==================== HELPER METHODS ====================

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Clear all data (for logout)
  void clearData() {
    _favorites.clear();
    _likedKurals.clear();
    _kuralStats.clear();
    _completedKurals.clear();
    _clearError();
    notifyListeners();
  }

  // ==================== BATCH OPERATIONS ====================

  // Load multiple Kural stats at once
  Future<void> loadMultipleKuralStats(List<int> kuralNumbers) async {
    try {
      for (final kuralNumber in kuralNumbers) {
        await _loadKuralStats(kuralNumber);
      }
    } catch (e) {
      // Fail silently
    }
  }

  // Preload data for better performance
  Future<void> preloadData() async {
    final sampleKurals = KuralData.getSampleKurals();
    final kuralNumbers = sampleKurals.map((k) => k.number).toList();
    await loadMultipleKuralStats(kuralNumbers);
  }
}