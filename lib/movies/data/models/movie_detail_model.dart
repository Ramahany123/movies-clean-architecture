import 'package:clean_architecture/movies/data/models/genres_model.dart';
import 'package:clean_architecture/movies/domain/entities/movie_detail.dart';

class MovieDetailModel extends MovieDetail {
  const MovieDetailModel({
    required super.id,
    required super.overview,
    required super.releaseDate,
    required super.backdropPath,
    required super.runtime,
    required super.title,
    required super.voteAverage,
    required super.genres,
  });

  factory MovieDetailModel.fromJson(Map<String, dynamic> json) =>
      MovieDetailModel(
        id: json["id"],
        overview: json["overview"] as String? ?? '',
        releaseDate: json["release_date"] as String? ?? '',
        backdropPath: json["backdrop_path"] as String? ?? '',
        runtime: json["runtime"] as int? ?? 0,
        title: json["title"],
        voteAverage: (json["vote_average"] as num?)?.toDouble() ?? 0,
        genres: List<GenresModel>.from(
          json["genres"].map((g) => GenresModel.fromJson(g)),
        ),
      );
}
