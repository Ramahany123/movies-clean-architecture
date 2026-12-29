import 'package:clean_architecture/movies/data/models/movie_model.dart';
import 'package:clean_architecture/movies/domain/entities/paginated_movies.dart';

class PaginatedMoviesModel extends PaginatedMovies {
  const PaginatedMoviesModel({
    required super.movies,
    required super.page,
    required super.totalResults,
    required super.totalPages,
  });

  factory PaginatedMoviesModel.fromJson(Map<String, dynamic> json) =>
      PaginatedMoviesModel(
        movies: (json["results"] as List<dynamic>)
            .map((i) => MovieModel.fromJson(i as Map<String, dynamic>))
            .toList(),
        page: json["page"] as int,
        totalResults: json["total_results"] as int,
        totalPages: json["total_pages"] as int,
      );
}
