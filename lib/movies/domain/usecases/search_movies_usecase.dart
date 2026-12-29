import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:clean_architecture/core/usecase/base_usecase.dart';
import 'package:clean_architecture/movies/domain/entities/paginated_movies.dart';
import 'package:clean_architecture/movies/domain/repository/movies_repo.dart';
import 'package:equatable/equatable.dart';

import '../../../core/utils/result.dart';

class SearchMoviesUsecase
    extends BaseUsecase<PaginatedMovies, SearchMoviesParameters> {
  final MoviesRepo _moviesRepo;
  SearchMoviesUsecase({required MoviesRepo moviesRepo})
    : _moviesRepo = moviesRepo;
  @override
  Future<Result<PaginatedMovies, Failure>> call(
    SearchMoviesParameters parameters,
  ) {
    return _moviesRepo.searchMovies(parameters);
  }
}

class SearchMoviesParameters extends Equatable {
  final String query;
  final int page;

  const SearchMoviesParameters({required this.query, this.page = 1});

  @override
  List<Object?> get props => [query, page];
}
