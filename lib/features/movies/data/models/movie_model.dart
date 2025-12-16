import '../../domain/entities/movie.dart';
import 'genre_model.dart';

class MovieModel {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final String releaseDate;
  final List<GenreModel> genres;
  final int? runtime;
  final String? tagline;

  const MovieModel({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.voteAverage,
    required this.releaseDate,
    this.genres = const [],
    this.runtime,
    this.tagline,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    List<GenreModel> genresList = [];
    if (json['genres'] != null) {
      genresList = (json['genres'] as List)
          .map((g) => GenreModel.fromJson(g))
          .toList();
    }

    return MovieModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      overview: json['overview'] as String? ?? '',
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      releaseDate: json['release_date'] as String? ?? '',
      genres: genresList,
      runtime: json['runtime'] as int?,
      tagline: json['tagline'] as String?,
    );
  }

  Movie toEntity() {
    return Movie(
      id: id,
      title: title,
      overview: overview,
      posterPath: posterPath,
      backdropPath: backdropPath,
      voteAverage: voteAverage,
      releaseDate: releaseDate,
      genres: genres.map((g) => g.toEntity()).toList(),
      runtime: runtime,
      tagline: tagline,
    );
  }
}
