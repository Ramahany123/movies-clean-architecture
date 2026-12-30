import 'package:clean_architecture/core/networking/api_error_handler.dart';
import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:clean_architecture/movies/data/data_source/movie_remote_data_source.dart';
import 'package:clean_architecture/movies/domain/entities/movie.dart';
import 'package:clean_architecture/movies/domain/entities/movie_detail.dart';
import 'package:clean_architecture/movies/domain/entities/paginated_movies.dart';
import 'package:clean_architecture/movies/domain/entities/recommendations.dart';
import 'package:clean_architecture/movies/domain/parameters/movie_details_parameters.dart';
import 'package:clean_architecture/movies/domain/parameters/movie_recommendations_parameters.dart';
import 'package:clean_architecture/movies/domain/parameters/search_movies_parameters.dart';
import 'package:clean_architecture/movies/domain/repository/movies_repo.dart';

class MoviesRepoImpl extends MoviesRepo {
  final MovieRemoteDataSource _movieRemoteDataSource;

  MoviesRepoImpl(this._movieRemoteDataSource);
  @override
  Future<Result<List<Movie>, Failure>> getNowPlayingMovies() async {
    return _handleRequest(() => _movieRemoteDataSource.getNowPlayingMovies());
  }

  @override
  Future<Result<List<Movie>, Failure>> getPopularMovies() async {
    return _handleRequest(() => _movieRemoteDataSource.getPopularMovies());
  }

  @override
  Future<Result<List<Movie>, Failure>> getTopRatedMovies() async {
    return _handleRequest(() => _movieRemoteDataSource.getTopRatedMovies());
  }

  @override
  Future<Result<MovieDetail, Failure>> getMovieDetail(
    MovieDetailsParameters parameters,
  ) {
    return _handleRequest(
      () => _movieRemoteDataSource.getMovieDetail(parameters),
    );
  }

  @override
  Future<Result<List<Recommendations>, Failure>> getMovieRecommendations(
    MovieRecommendationsParameters parameters,
  ) {
    return _handleRequest(
      () => _movieRemoteDataSource.getMovieRecommendations(parameters),
    );
  }

  @override
  Future<Result<PaginatedMovies, Failure>> searchMovies(
    SearchMoviesParameters parameters,
  ) {
    return _handleRequest(
      () => _movieRemoteDataSource.searchMovies(parameters),
    );
  }
}

Future<Result<T, Failure>> _handleRequest<T>(
  Future<T> Function() request,
) async {
  try {
    final result = await request();
    return Success(result);
  } catch (e) {
    return ResultFailure(ApiErrorHandler.handle(e));
  }
}
