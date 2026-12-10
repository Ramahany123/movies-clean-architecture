import 'package:equatable/equatable.dart';

import 'movie.dart';

class PaginatedMovies extends Equatable {
  final List<Movie> movies;
  final int page;
  final int totalResults;
  final int totalPages;

  const PaginatedMovies({
    required this.movies,
    required this.page,
    required this.totalResults,
    required this.totalPages,
  });

  bool get hasMore => page < totalPages;

  @override
  List<Object?> get props => [movies, page, totalResults, totalPages];
}
