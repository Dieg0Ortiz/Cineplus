import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/movie.dart';

class FavoritesProvider extends ChangeNotifier {
  static const String _favoritesKey = 'favorite_movies';

  List<Movie> _favorites = [];
  Set<int> _favoriteIds = {};
  bool _isLoading = false;

  List<Movie> get favorites => _favorites;
  bool get isLoading => _isLoading;

  bool isFavorite(int movieId) => _favoriteIds.contains(movieId);

  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = prefs.getStringList(_favoritesKey) ?? [];

      _favorites = favoritesJson.map((json) {
        final map = jsonDecode(json) as Map<String, dynamic>;
        return Movie(
          id: map['id'] as int,
          title: map['title'] as String,
          overview: map['overview'] as String,
          posterPath: map['posterPath'] as String?,
          backdropPath: map['backdropPath'] as String?,
          voteAverage: (map['voteAverage'] as num).toDouble(),
          releaseDate: map['releaseDate'] as String,
        );
      }).toList();

      _favoriteIds = _favorites.map((m) => m.id).toSet();
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Movie movie) async {
    if (isFavorite(movie.id)) {
      await _removeFavorite(movie.id);
    } else {
      await _addFavorite(movie);
    }
  }

  Future<void> _addFavorite(Movie movie) async {
    _favorites.insert(0, movie);
    _favoriteIds.add(movie.id);
    notifyListeners();
    await _saveFavorites();
  }

  Future<void> _removeFavorite(int movieId) async {
    _favorites.removeWhere((m) => m.id == movieId);
    _favoriteIds.remove(movieId);
    notifyListeners();
    await _saveFavorites();
  }

  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = _favorites.map((movie) {
        return jsonEncode({
          'id': movie.id,
          'title': movie.title,
          'overview': movie.overview,
          'posterPath': movie.posterPath,
          'backdropPath': movie.backdropPath,
          'voteAverage': movie.voteAverage,
          'releaseDate': movie.releaseDate,
        });
      }).toList();

      await prefs.setStringList(_favoritesKey, favoritesJson);
    } catch (e) {
      debugPrint('Error saving favorites: $e');
    }
  }

  Future<void> clearFavorites() async {
    _favorites = [];
    _favoriteIds = {};
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_favoritesKey);
    } catch (e) {
      debugPrint('Error clearing favorites: $e');
    }
  }
}
