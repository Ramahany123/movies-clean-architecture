import 'dart:async';
import 'package:clean_architecture/core/utils/enums.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:clean_architecture/movies/domain/entities/movie_detail.dart';
import 'package:clean_architecture/movies/domain/entities/recommendations.dart';
import 'package:clean_architecture/movies/domain/parameters/movie_details_parameters.dart';
import 'package:clean_architecture/movies/domain/parameters/movie_recommendations_parameters.dart';
import 'package:clean_architecture/movies/domain/usecases/get_movie_details_usecase.dart';
import 'package:clean_architecture/movies/domain/usecases/get_movie_recommendations_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'movie_details_event.dart';
part 'movie_details_state.dart';

class MovieDetailsBloc extends Bloc<MovieDetailsEvent, MovieDetailsState> {
  final GetMovieDetailsUsecase getMovieDetailsUsecase;
  final GetMovieRecommendationsUsecase getMovieRecommendationsUsecase;
  MovieDetailsBloc({
    required this.getMovieDetailsUsecase,
    required this.getMovieRecommendationsUsecase,
  }) : super(const MovieDetailsState()) {
    on<GetMovieDetailsEvent>(_getMovieDetails);

    on<GetMovieRecommendationsEvent>(_getMovieRecommendations);
  }

  FutureOr<void> _getMovieDetails(
    GetMovieDetailsEvent event,
    Emitter<MovieDetailsState> emit,
  ) async {
    final result = await getMovieDetailsUsecase(
      MovieDetailsParameters(movieId: event.movieId),
    );
    switch (result) {
      case Success(data: final movieDetail):
        emit(
          state.copyWith(
            movieDetail: movieDetail,
            movieDetailState: RequestState.loaded,
          ),
        );

      case ResultFailure(error: final failure):
        emit(
          state.copyWith(
            movieDetailState: RequestState.error,
            movieDetailMessage: failure.message,
          ),
        );
    }
  }

  FutureOr<void> _getMovieRecommendations(
    GetMovieRecommendationsEvent event,
    Emitter<MovieDetailsState> emit,
  ) async {
    final result = await getMovieRecommendationsUsecase(
      MovieRecommendationsParameters(movieId: event.movieId),
    );

    switch (result) {
      case Success(data: final movieRecommendations):
        emit(
          state.copyWith(
            movieRecommendations: movieRecommendations,
            movieRecommendationsState: RequestState.loaded,
          ),
        );
      case ResultFailure(error: final failure):
        emit(
          state.copyWith(
            movieRecommendationsMessage: failure.message,
            movieRecommendationsState: RequestState.error,
          ),
        );
    }
  }
}
