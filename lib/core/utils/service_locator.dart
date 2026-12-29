import 'package:clean_architecture/core/networking/api_endpoints.dart';
import 'package:clean_architecture/core/networking/api_interceptor.dart';
import 'package:clean_architecture/core/networking/api_service.dart';
import 'package:clean_architecture/movies/data/data_source/movie_remote_data_source.dart';
import 'package:clean_architecture/movies/data/repository/movies_repo_impl.dart';
import 'package:clean_architecture/movies/domain/repository/movies_repo.dart';
import 'package:clean_architecture/movies/domain/usecases/get_movie_details_usecase.dart';
import 'package:clean_architecture/movies/domain/usecases/get_movie_recommendations_usecase.dart';
import 'package:clean_architecture/movies/domain/usecases/get_playing_now_movies_usecase.dart';
import 'package:clean_architecture/movies/domain/usecases/get_popular_movies_usecase.dart';
import 'package:clean_architecture/movies/domain/usecases/get_top_rated_movies_usecase.dart';
import 'package:clean_architecture/movies/domain/usecases/search_movies_usecase.dart';
import 'package:clean_architecture/movies/presentation/controller/bloc/movie_details_bloc.dart';
import 'package:clean_architecture/movies/presentation/controller/bloc/movies_bloc.dart';
import 'package:clean_architecture/movies/presentation/controller/bloc/search_movies_bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator({required String tmdbReadToken}) async {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );
  dio.interceptors.add(ApiInterceptor(token: tmdbReadToken));
  if (kDebugMode) {
    dio.interceptors.add(LogInterceptor(requestHeader: false));
  }
  sl.registerLazySingleton<Dio>(() => dio);

  sl.registerLazySingleton<ApiService>(() => ApiService(sl<Dio>()));

  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(sl<ApiService>()),
  );

  sl.registerLazySingleton<MoviesRepo>(
    () => MoviesRepoImpl(sl<MovieRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => GetPlayingNowMoviesUsecase(moviesRepo: sl()));
  sl.registerLazySingleton(() => GetPopularMoviesUsecase(moviesRepo: sl()));
  sl.registerLazySingleton(
    () => GetTopRatedMoviesUsecase(baseMoviesRepo: sl()),
  );
  sl.registerLazySingleton(() => GetMovieDetailsUsecase(moviesRepo: sl()));
  sl.registerLazySingleton(
    () => GetMovieRecommendationsUsecase(moviesRepo: sl()),
  );
  sl.registerLazySingleton(() => SearchMoviesUsecase(moviesRepo: sl()));

  sl.registerFactory(
    () => MoviesBloc(
      sl<GetPlayingNowMoviesUsecase>(),
      sl<GetPopularMoviesUsecase>(),
      sl<GetTopRatedMoviesUsecase>(),
    ),
  );

  sl.registerFactory(
    () => MovieDetailsBloc(
      getMovieDetailsUsecase: sl(),
      getMovieRecommendationsUsecase: sl(),
    ),
  );

  sl.registerFactory(() => SearchMoviesBloc(searchMoviesUsecase: sl()));
}
