import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:clean_architecture/core/usecase/base_usecase.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:clean_architecture/movies/domain/entities/recommendations.dart';
import 'package:clean_architecture/movies/domain/parameters/movie_recommendations_parameters.dart';
import 'package:clean_architecture/movies/domain/repository/movies_repo.dart';

class GetMovieRecommendationsUsecase
    extends BaseUsecase<List<Recommendations>, MovieRecommendationsParameters> {
  final MoviesRepo moviesRepo;

  GetMovieRecommendationsUsecase({required this.moviesRepo});
  @override
  Future<Result<List<Recommendations>, Failure>> call(
    MovieRecommendationsParameters parameters,
  ) async {
    return await moviesRepo.getMovieRecommendations(parameters);
  }
}
