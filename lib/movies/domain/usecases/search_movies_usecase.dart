import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:clean_architecture/core/usecase/base_usecase.dart';
import 'package:clean_architecture/movies/domain/entities/paginated_movies.dart';
import 'package:clean_architecture/movies/domain/parameters/search_movies_parameters.dart';
import 'package:clean_architecture/movies/domain/repository/movies_repo.dart';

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
