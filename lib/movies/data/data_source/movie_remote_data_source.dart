import 'package:clean_architecture/core/networking/api_endpoints.dart';
import 'package:clean_architecture/core/networking/api_service.dart';
import 'package:clean_architecture/movies/data/models/movie_detail_model.dart';
import 'package:clean_architecture/movies/data/models/movie_model.dart';
import 'package:clean_architecture/movies/data/models/paginated_movies_model.dart';
import 'package:clean_architecture/movies/data/models/recommendations_model.dart';
import 'package:clean_architecture/movies/domain/parameters/movie_details_parameters.dart';
import 'package:clean_architecture/movies/domain/parameters/movie_recommendations_parameters.dart';
import 'package:clean_architecture/movies/domain/parameters/search_movies_parameters.dart';
import 'package:dio/dio.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getNowPlayingMovies();
  Future<List<MovieModel>> getPopularMovies();
  Future<List<MovieModel>> getTopRatedMovies();
  Future<MovieDetailModel> getMovieDetail(MovieDetailsParameters parameters);
  Future<List<RecommendationsModel>> getMovieRecommendations(
    MovieRecommendationsParameters parameters,
  );
  Future<PaginatedMoviesModel> searchMovies(SearchMoviesParameters parameters);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final ApiService _apiService;

  MovieRemoteDataSourceImpl(this._apiService);
  @override
  Future<List<MovieModel>> getNowPlayingMovies() async {
    final Response response = await _apiService.getRequest(
      endpoint: ApiEndpoints.nowPlayingMovies,
    );
    final List<dynamic> results = response.data['results'] as List<dynamic>;
    return results.map((json) => MovieModel.fromJson(json)).toList();
  }

  @override
  Future<List<MovieModel>> getPopularMovies() async {
    final Response response = await _apiService.getRequest(
      endpoint: ApiEndpoints.popularMovies,
    );
    final List<dynamic> results = response.data['results'] as List<dynamic>;
    return results.map((json) => MovieModel.fromJson(json)).toList();
  }

  @override
  Future<List<MovieModel>> getTopRatedMovies() async {
    final Response response = await _apiService.getRequest(
      endpoint: ApiEndpoints.topRatedMovies,
    );
    final List<dynamic> results = response.data['results'] as List<dynamic>;
    return results.map((json) => MovieModel.fromJson(json)).toList();
  }

  @override
  Future<MovieDetailModel> getMovieDetail(
    MovieDetailsParameters paramteres,
  ) async {
    final Response response = await _apiService.getRequest(
      endpoint: ApiEndpoints.movieDetail(paramteres.movieId),
    );
    return MovieDetailModel.fromJson(response.data);
  }

  @override
  Future<List<RecommendationsModel>> getMovieRecommendations(
    MovieRecommendationsParameters parameters,
  ) async {
    final Response response = await _apiService.getRequest(
      endpoint: ApiEndpoints.movieRecommendations(parameters.movieId),
    );
    final List<dynamic> results = response.data["results"] as List<dynamic>;
    return List.from(
      results.map((json) => RecommendationsModel.fromJson(json)),
    );
  }

  @override
  Future<PaginatedMoviesModel> searchMovies(
    SearchMoviesParameters parameters,
  ) async {
    final Response response = await _apiService.getRequest(
      endpoint: ApiEndpoints.searchMovies,
      queryParameters: {"query": parameters.query, "page": parameters.page},
    );
    return PaginatedMoviesModel.fromJson(response.data);
  }
}
