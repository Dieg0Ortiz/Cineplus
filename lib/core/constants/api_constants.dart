class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String apiKey = '8686a8f76bbe9ea175bda4f9e83f0bb3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p';
  static const String posterSize = 'w500';
  static const String backdropSize = 'w780';

  static String getPosterUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl/$posterSize$path';
  }

  static String getBackdropUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl/$backdropSize$path';
  }

  static const String popularMovies = '/movie/popular';
  static const String nowPlayingMovies = '/movie/now_playing';
  static const String upcomingMovies = '/movie/upcoming';
  static const String topRatedMovies = '/movie/top_rated';
  static const String searchMovies = '/search/movie';
  static const String genreList = '/genre/movie/list';

  static String movieDetails(int id) => '/movie/$id';
  static String movieCredits(int id) => '/movie/$id/credits';
  static String similarMovies(int id) => '/movie/$id/similar';
  static String movieVideos(int id) => '/movie/$id/videos';

  static const String profileSize = 'w185';

  static String getProfileUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl/$profileSize$path';
  }
}
