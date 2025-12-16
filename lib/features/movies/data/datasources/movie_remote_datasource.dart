import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../models/movie_model.dart';
import '../models/cast_model.dart';
import '../models/video_model.dart';

class MovieRemoteDataSource {
  final http.Client _client;

  MovieRemoteDataSource({http.Client? client})
    : _client = client ?? http.Client();

  Future<List<MovieModel>> getPopularMovies() async {
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.popularMovies}?api_key=${ApiConstants.apiKey}&language=es-ES',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => MovieModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load popular movies');
    }
  }

  Future<List<MovieModel>> getNowPlayingMovies() async {
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.nowPlayingMovies}?api_key=${ApiConstants.apiKey}&language=es-ES',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => MovieModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load now playing movies');
    }
  }

  Future<List<MovieModel>> getUpcomingMovies() async {
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.upcomingMovies}?api_key=${ApiConstants.apiKey}&language=es-ES',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => MovieModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load upcoming movies');
    }
  }

  Future<List<MovieModel>> getTopRatedMovies() async {
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.topRatedMovies}?api_key=${ApiConstants.apiKey}&language=es-ES',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => MovieModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load top rated movies');
    }
  }

  Future<List<MovieModel>> searchMovies(String query) async {
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.searchMovies}?api_key=${ApiConstants.apiKey}&language=es-ES&query=$query',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => MovieModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to search movies');
    }
  }

  Future<MovieModel> getMovieDetails(int id) async {
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.movieDetails(id)}?api_key=${ApiConstants.apiKey}&language=es-ES',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return MovieModel.fromJson(data);
    } else {
      throw Exception('Failed to load movie details');
    }
  }

  Future<List<CastModel>> getMovieCredits(int id) async {
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.movieCredits(id)}?api_key=${ApiConstants.apiKey}&language=es-ES',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final cast = data['cast'] as List;
      return cast.take(15).map((json) => CastModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load movie credits');
    }
  }

  Future<List<MovieModel>> getSimilarMovies(int id) async {
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.similarMovies(id)}?api_key=${ApiConstants.apiKey}&language=es-ES',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.take(10).map((json) => MovieModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load similar movies');
    }
  }

  Future<List<VideoModel>> getMovieVideos(int id) async {
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.movieVideos(id)}?api_key=${ApiConstants.apiKey}&language=es-ES',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => VideoModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load movie videos');
    }
  }
}
