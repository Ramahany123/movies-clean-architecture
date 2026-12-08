import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:clean_architecture/movies/domain/entities/movie.dart';
import 'package:clean_architecture/movies/domain/entities/movie_detail.dart';
import 'package:clean_architecture/movies/domain/entities/recommendations.dart';
import 'package:clean_architecture/movies/domain/usecases/get_movie_details_usecase.dart';
import 'package:clean_architecture/movies/domain/usecases/get_movie_recommendations_usecase.dart';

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
}
