import 'package:flutter/foundation.dart';
import '../../domain/entities/movie.dart';
import '../../domain/entities/cast.dart';
import '../../domain/entities/video.dart';
import '../../data/repositories/movie_repository_impl.dart';

class MovieProvider extends ChangeNotifier {
  final MovieRepositoryImpl _repository;

  MovieProvider({MovieRepositoryImpl? repository})
    : _repository = repository ?? MovieRepositoryImpl();

  List<Movie> _popularMovies = [];
  List<Movie> _nowPlayingMovies = [];
  List<Movie> _upcomingMovies = [];
  List<Movie> _topRatedMovies = [];
  List<Movie> _searchResults = [];
  List<Cast> _movieCredits = [];
  List<Movie> _similarMovies = [];
  List<Video> _movieVideos = [];
  Movie? _selectedMovie;
  bool _isLoading = false;
  bool _isSearching = false;
  String? _error;
  String _searchQuery = '';

  List<Movie> get popularMovies => _popularMovies;
  List<Movie> get nowPlayingMovies => _nowPlayingMovies;
  List<Movie> get upcomingMovies => _upcomingMovies;
  List<Movie> get topRatedMovies => _topRatedMovies;
  List<Movie> get searchResults => _searchResults;
  List<Cast> get movieCredits => _movieCredits;
  List<Movie> get similarMovies => _similarMovies;
  List<Video> get movieVideos => _movieVideos;
  Movie? get selectedMovie => _selectedMovie;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  Video? get trailer {
    try {
      return _movieVideos.firstWhere((v) => v.isYouTubeTrailer);
    } catch (_) {
      return _movieVideos.isNotEmpty ? _movieVideos.first : null;
    }
  }

  Future<void> loadMovies() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.getPopularMovies(),
        _repository.getNowPlayingMovies(),
        _repository.getUpcomingMovies(),
        _repository.getTopRatedMovies(),
      ]);

      _popularMovies = results[0];
      _nowPlayingMovies = results[1];
      _upcomingMovies = results[2];
      _topRatedMovies = results[3];
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMovieDetails(int id) async {
    _isLoading = true;
    _error = null;
    _movieCredits = [];
    _similarMovies = [];
    _movieVideos = [];
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.getMovieDetails(id),
        _repository.getMovieCredits(id),
        _repository.getSimilarMovies(id),
        _repository.getMovieVideos(id),
      ]);

      _selectedMovie = results[0] as Movie;
      _movieCredits = results[1] as List<Cast>;
      _similarMovies = results[2] as List<Movie>;
      _movieVideos = results[3] as List<Video>;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchMovies(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      _searchQuery = '';
      notifyListeners();
      return;
    }

    _isSearching = true;
    _searchQuery = query;
    _error = null;
    notifyListeners();

    try {
      _searchResults = await _repository.searchMovies(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  void clearSearch() {
    _searchResults = [];
    _searchQuery = '';
    notifyListeners();
  }

  void clearSelectedMovie() {
    _selectedMovie = null;
    _movieCredits = [];
    _similarMovies = [];
    _movieVideos = [];
  }
}
