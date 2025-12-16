import '../entities/movie.dart';
import '../entities/cast.dart';
import '../entities/video.dart';

abstract class MovieRepository {
  Future<List<Movie>> getPopularMovies();
  Future<List<Movie>> getNowPlayingMovies();
  Future<List<Movie>> getUpcomingMovies();
  Future<List<Movie>> getTopRatedMovies();
  Future<List<Movie>> searchMovies(String query);
  Future<Movie> getMovieDetails(int id);
  Future<List<Cast>> getMovieCredits(int id);
  Future<List<Movie>> getSimilarMovies(int id);
  Future<List<Video>> getMovieVideos(int id);
}
