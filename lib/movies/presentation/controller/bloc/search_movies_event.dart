part of 'search_movies_bloc.dart';

sealed class SearchMoviesEvent extends Equatable {
  const SearchMoviesEvent();

  @override
  List<Object> get props => [];
}

final class SearchSubmittedEvent extends SearchMoviesEvent {
  final String query;

  const SearchSubmittedEvent({required this.query});

  @override
  List<Object> get props => [query];
}

final class SearchRetryRequestedEvent extends SearchMoviesEvent {
  const SearchRetryRequestedEvent();
}

final class LoadMoreRequestedEvent extends SearchMoviesEvent {
  const LoadMoreRequestedEvent();
}

final class LoadMoreRetryRequestedEvent extends SearchMoviesEvent {
  const LoadMoreRetryRequestedEvent();
}

final class SearchClearedEvent extends SearchMoviesEvent {
  const SearchClearedEvent();
}
