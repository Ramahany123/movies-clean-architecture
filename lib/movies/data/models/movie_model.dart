import 'package:clean_architecture/movies/domain/entities/movie.dart';

class MovieModel extends Movie {
  const MovieModel({
    required super.id,
    required super.title,
    required super.backdropPath,
    required super.overview,
    required super.voteAverage,
    required super.releaseDate,
    required super.genreIds,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) => MovieModel(
    id: json["id"],
    title: json["title"],
    backdropPath: json["backdrop_path"] as String? ?? '',
    overview: json["overview"],
    voteAverage: (json["vote_average"] as num).toDouble(),
    releaseDate: json["release_date"],
    genreIds: List<int>.from(json["genre_ids"]),
  );
}
