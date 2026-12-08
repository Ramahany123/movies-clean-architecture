part of 'movies_bloc.dart';

class MoviesState extends Equatable {
  final List<Movie> nowPlayingMovies;
  final RequestState nowPlayingState;

  final List<Movie> popularMovies;
  final RequestState popularState;

  final List<Movie> topRatedMovies;
  final RequestState topRatedState;

  final String message;
  const MoviesState({
    this.nowPlayingMovies = const [],
    this.nowPlayingState = RequestState.loading,
    this.popularMovies = const [],
    this.popularState = RequestState.loading,
    this.topRatedMovies = const [],
    this.topRatedState = RequestState.loading,
    this.message = '',
  });

  MoviesState copyWith({
    List<Movie>? nowPlayingMovies,
    RequestState? nowPlayingState,
    List<Movie>? popularMovies,
    RequestState? popularState,
    List<Movie>? topRatedMovies,
    RequestState? topRatedState,
    String? message,
  }) {
    return MoviesState(
      nowPlayingMovies: nowPlayingMovies ?? this.nowPlayingMovies,
      nowPlayingState: nowPlayingState ?? this.nowPlayingState,
      message: message ?? this.message,
      popularMovies: popularMovies ?? this.popularMovies,
      popularState: popularState ?? this.popularState,
      topRatedMovies: topRatedMovies ?? this.topRatedMovies,
      topRatedState: topRatedState ?? this.topRatedState,
    );
  }

  @override
  List<Object> get props => [
    nowPlayingMovies,
    nowPlayingState,
    popularMovies,
    popularState,
    topRatedMovies,
    topRatedState,
    message,
  ];
}
