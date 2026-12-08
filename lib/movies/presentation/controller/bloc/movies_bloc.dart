import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:clean_architecture/core/usecase/base_usecase.dart';
import 'package:clean_architecture/core/utils/enums.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:clean_architecture/movies/domain/entities/movie.dart';
import 'package:clean_architecture/movies/domain/usecases/get_playing_now_movies_usecase.dart';
import 'package:clean_architecture/movies/domain/usecases/get_popular_movies_usecase.dart';
import 'package:clean_architecture/movies/domain/usecases/get_top_rated_movies_usecase.dart';
import 'package:equatable/equatable.dart';

part 'movies_event.dart';
part 'movies_state.dart';

class MoviesBloc extends Bloc<MoviesEvent, MoviesState> {
  final GetPlayingNowMoviesUsecase getPlayingNowMoviesUsecase;
  final GetPopularMoviesUsecase getPopularMoviesUsecase;
  final GetTopRatedMoviesUsecase getTopRatedMoviesUsecase;
  MoviesBloc(
    this.getPlayingNowMoviesUsecase,
    this.getPopularMoviesUsecase,
    this.getTopRatedMoviesUsecase,
  ) : super(const MoviesState()) {
    on<GetNowPlayingMoviesEvent>(_getNowPlayingMovies);
    on<GetPopularMoviesEvent>(_getPopularMovies);
    on<GetTopRatedMoviesEvent>(_getTopRatedMovies);
  }

  FutureOr<void> _getPopularMovies(event, emit) async {
    // emit(state.copyWith(popularState: RequestState.loading));
    final result = await getPopularMoviesUsecase(NoParameters());

    switch (result) {
      case Success(data: final movies):
        emit(
          state.copyWith(
            popularMovies: movies,
            popularState: RequestState.loaded,
          ),
        );
      case ResultFailure(error: final failure):
        emit(
          state.copyWith(
            message: failure.message,
            popularState: RequestState.error,
          ),
        );
    }
  }

  FutureOr<void> _getTopRatedMovies(event, emit) async {
    // emit(state.copyWith(topRatedState: RequestState.loading));
    final result = await getTopRatedMoviesUsecase(NoParameters());

    switch (result) {
      case Success(data: final movies):
        emit(
          state.copyWith(
            topRatedMovies: movies,
            topRatedState: RequestState.loaded,
          ),
        );
      case ResultFailure(error: final failure):
        emit(
          state.copyWith(
            message: failure.message,
            topRatedState: RequestState.error,
          ),
        );
    }
  }

  FutureOr<void> _getNowPlayingMovies(event, emit) async {
    // emit(state.copyWith(nowPlayingState: RequestState.loading));
    final result = await getPlayingNowMoviesUsecase(NoParameters());
    switch (result) {
      case Success(data: final movies):
        emit(
          state.copyWith(
            nowPlayingMovies: movies,
            nowPlayingState: RequestState.loaded,
          ),
        );
      case ResultFailure(error: final failure):
        emit(
          state.copyWith(
            nowPlayingState: RequestState.error,
            message: failure.message,
          ),
        );
    }
  }
}
