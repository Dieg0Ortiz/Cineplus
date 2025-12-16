import '../../domain/entities/movie.dart';
import '../../domain/entities/cast.dart';
import '../../domain/entities/video.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_remote_datasource.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource _remoteDataSource;

  MovieRepositoryImpl({MovieRemoteDataSource? remoteDataSource})
    : _remoteDataSource = remoteDataSource ?? MovieRemoteDataSource();

  @override
  Future<List<Movie>> getPopularMovies() async {
    final models = await _remoteDataSource.getPopularMovies();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Movie>> getNowPlayingMovies() async {
    final models = await _remoteDataSource.getNowPlayingMovies();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Movie>> getUpcomingMovies() async {
    final models = await _remoteDataSource.getUpcomingMovies();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Movie>> getTopRatedMovies() async {
    final models = await _remoteDataSource.getTopRatedMovies();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Movie>> searchMovies(String query) async {
    final models = await _remoteDataSource.searchMovies(query);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Movie> getMovieDetails(int id) async {
    final model = await _remoteDataSource.getMovieDetails(id);
    return model.toEntity();
  }

  @override
  Future<List<Cast>> getMovieCredits(int id) async {
    final models = await _remoteDataSource.getMovieCredits(id);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Movie>> getSimilarMovies(int id) async {
    final models = await _remoteDataSource.getSimilarMovies(id);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Video>> getMovieVideos(int id) async {
    final models = await _remoteDataSource.getMovieVideos(id);
    return models.map((model) => model.toEntity()).toList();
  }
}
