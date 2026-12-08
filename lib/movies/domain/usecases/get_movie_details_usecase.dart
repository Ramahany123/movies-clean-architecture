import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:clean_architecture/core/usecase/base_usecase.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:clean_architecture/movies/domain/entities/movie_detail.dart';
import 'package:clean_architecture/movies/domain/repository/movies_repo.dart';
import 'package:equatable/equatable.dart';

class GetMovieDetailsUsecase
    extends BaseUsecase<MovieDetail, MovieDetailsParameters> {
  final MoviesRepo moviesRepo;

  GetMovieDetailsUsecase({required this.moviesRepo});
  @override
  Future<Result<MovieDetail, Failure>> call(
    MovieDetailsParameters parameters,
  ) async {
    return await moviesRepo.getMovieDetail(parameters);
  }
}

class MovieDetailsParameters extends Equatable {
  final int movieId;

  const MovieDetailsParameters({required this.movieId});

  @override
  List<Object?> get props => [movieId];
}
