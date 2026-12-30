import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:clean_architecture/movies/domain/entities/movie.dart';
import 'package:clean_architecture/movies/domain/entities/movie_detail.dart';
import 'package:clean_architecture/movies/domain/entities/paginated_movies.dart';
import 'package:clean_architecture/movies/domain/entities/recommendations.dart';
import 'package:clean_architecture/movies/domain/parameters/movie_details_parameters.dart';
import 'package:clean_architecture/movies/domain/parameters/movie_recommendations_parameters.dart';
import 'package:clean_architecture/movies/domain/parameters/search_movies_parameters.dart';

abstract class MoviesRepo {
  Future<Result<List<Movie>, Failure>> getNowPlayingMovies();
  Future<Result<List<Movie>, Failure>> getPopularMovies();
  Future<Result<List<Movie>, Failure>> getTopRatedMovies();
  Future<Result<MovieDetail, Failure>> getMovieDetail(
    MovieDetailsParameters parameters,
  );
  Future<Result<List<Recommendations>, Failure>> getMovieRecommendations(
    MovieRecommendationsParameters parameters,
  );

  Future<Result<PaginatedMovies, Failure>> searchMovies(
    SearchMoviesParameters parameters,
  );
}
