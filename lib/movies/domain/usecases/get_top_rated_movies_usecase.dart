// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:clean_architecture/core/usecase/base_usecase.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:clean_architecture/movies/domain/entities/movie.dart';
import 'package:clean_architecture/movies/domain/repository/movies_repo.dart';

class GetTopRatedMoviesUsecase extends BaseUsecase<List<Movie>, NoParameters> {
  final MoviesRepo baseMoviesRepo;
  GetTopRatedMoviesUsecase({required this.baseMoviesRepo});

  @override
  Future<Result<List<Movie>, Failure>> call(NoParameters noParameters) async {
    return await baseMoviesRepo.getTopRatedMovies();
  }
}
