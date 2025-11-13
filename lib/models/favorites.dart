import 'kural.dart';

class FavoritesManager {
  static final FavoritesManager _instance = FavoritesManager._internal();
  factory FavoritesManager() => _instance;
  FavoritesManager._internal();

  final List<Kural> _favorites = [];

  List<Kural> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(int kuralNumber) {
    return _favorites.any((k) => k.number == kuralNumber);
  }

  void toggleFavorite(Kural kural) {
    if (isFavorite(kural.number)) {
      _favorites.removeWhere((k) => k.number == kural.number);
    } else {
      _favorites.add(kural);
    }
  }

  void addFavorite(Kural kural) {
    if (!isFavorite(kural.number)) {
      _favorites.add(kural);
    }
  }

  void removeFavorite(int kuralNumber) {
    _favorites.removeWhere((k) => k.number == kuralNumber);
  }
}
