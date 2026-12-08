part of 'movie_details_bloc.dart';

class MovieDetailsState extends Equatable {
  const MovieDetailsState({
    this.movieDetail,
    this.movieDetailState = RequestState.loading,
    this.movieDetailMessage = "",
    this.movieRecommendations = const [],
    this.movieRecommendationsState = RequestState.loading,
    this.movieRecommendationsMessage = "",
  });

  final MovieDetail? movieDetail;
  final RequestState movieDetailState;
  final String movieDetailMessage;
  final List<Recommendations> movieRecommendations;
  final RequestState movieRecommendationsState;
  final String movieRecommendationsMessage;

  MovieDetailsState copyWith({
    MovieDetail? movieDetail,
    RequestState? movieDetailState,
    String? movieDetailMessage,
    List<Recommendations>? movieRecommendations,
    RequestState? movieRecommendationsState,
    String? movieRecommendationsMessage,
  }) {
    return MovieDetailsState(
      movieDetail: movieDetail ?? this.movieDetail,
      movieDetailState: movieDetailState ?? this.movieDetailState,
      movieDetailMessage: movieDetailMessage ?? this.movieDetailMessage,
      movieRecommendations: movieRecommendations ?? this.movieRecommendations,
      movieRecommendationsState:
          movieRecommendationsState ?? this.movieRecommendationsState,
      movieRecommendationsMessage:
          movieRecommendationsMessage ?? this.movieRecommendationsMessage,
    );
  }

  @override
  List<Object?> get props => [
    movieDetail,
    movieDetailState,
    movieDetailMessage,
    movieRecommendations,
    movieRecommendationsState,
    movieRecommendationsMessage,
  ];
}
