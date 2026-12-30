import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:clean_architecture/movies/domain/parameters/search_movies_parameters.dart';
import 'package:clean_architecture/movies/domain/usecases/search_movies_usecase.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/movie.dart';

part 'search_movies_event.dart';
part 'search_movies_state.dart';

/// Event handlers in this bloc must preserve the invariants documented on
/// [SearchMoviesState].
class SearchMoviesBloc extends Bloc<SearchMoviesEvent, SearchMoviesState> {
  final SearchMoviesUsecase _searchMoviesUsecase;
  int _searchGeneration = 0;
  SearchMoviesBloc({required SearchMoviesUsecase searchMoviesUsecase})
    : _searchMoviesUsecase = searchMoviesUsecase,
      super(const SearchMoviesState()) {
    on<SearchSubmittedEvent>(_onSearchSubmitted, transformer: restartable());
    on<SearchClearedEvent>(_onSearchCleared);
    on<SearchRetryRequestedEvent>(_onSearchRetry);
    on<LoadMoreRequestedEvent>(_onLoadMore);
    on<LoadMoreRetryRequestedEvent>(_onPaginationRetry);
  }

  Future<void> _onSearchSubmitted(
    SearchSubmittedEvent event,
    Emitter<SearchMoviesState> emit,
  ) async {
    final query = event.query.trim();
    // Ignore redundant successful searches.
    // if (query == state.query && state.primaryStatus == PrimaryStatus.success) {
    //   return;
    // }
    // Invalidate the current search session.
    if (query.isEmpty) {
      ++_searchGeneration;
      emit(const SearchMoviesState(message: 'Enter a movie title to search.'));
      return;
    }
    // Start a new search session.
    final generation = ++_searchGeneration;
    await _searchFirstPage(query: query, emit: emit, generation: generation);
  }

  void _onSearchCleared(
    SearchClearedEvent event,
    Emitter<SearchMoviesState> emit,
  ) {
    _searchGeneration++;
    emit(const SearchMoviesState());
  }

  Future<void> _onSearchRetry(
    SearchRetryRequestedEvent event,
    Emitter<SearchMoviesState> emit,
  ) async {
    if (state.primaryStatus != PrimaryStatus.failure || state.query.isEmpty) {
      return;
    }
    await _searchFirstPage(
      query: state.query,
      emit: emit,
      generation: _searchGeneration,
    );
  }

  Future<void> _searchFirstPage({
    required String query,
    required Emitter<SearchMoviesState> emit,
    required int generation,
  }) async {
    emit(SearchMoviesState(primaryStatus: PrimaryStatus.loading, query: query));

    final result = await _searchMoviesUsecase(
      SearchMoviesParameters(query: query),
    );

    // Protect against outdated or cancelled operations.
    if (generation != _searchGeneration || emit.isDone) {
      return;
    }

    switch (result) {
      case Success(data: final paginatedMovies):
        emit(
          SearchMoviesState(
            query: query,
            movies: paginatedMovies.movies,
            primaryStatus: PrimaryStatus.success,
            currentPage: paginatedMovies.page,
            totalPages: paginatedMovies.totalPages,
            totalResults: paginatedMovies.totalResults,
          ),
        );

      case ResultFailure(error: final failure):
        emit(
          SearchMoviesState(
            query: query,
            primaryStatus: PrimaryStatus.failure,
            message: failure.message,
          ),
        );
    }
  }

  Future<void> _onLoadMore(
    LoadMoreRequestedEvent event,
    Emitter<SearchMoviesState> emit,
  ) async {
    if (!state.canLoadMore) {
      return;
    }
    await _loadNextPage(emit);
  }

  Future<void> _onPaginationRetry(
    LoadMoreRetryRequestedEvent event,
    Emitter<SearchMoviesState> emit,
  ) async {
    if (!state.canRetryPagination) {
      return;
    }
    await _loadNextPage(emit);
  }

  Future<void> _loadNextPage(Emitter<SearchMoviesState> emit) async {
    final generation = _searchGeneration;
    final nextPage = state.currentPage + 1;
    final query = state.query;
    final movies = state.movies;
    emit(
      state.copyWith(
        paginationStatus: PaginationStatus.loading,
        paginationFailureMessage: null,
      ),
    );
    final result = await _searchMoviesUsecase(
      SearchMoviesParameters(query: query, page: nextPage),
    );
    if (generation != _searchGeneration || emit.isDone) {
      return;
    }
    switch (result) {
      case Success(data: final paginatedMovies):
        final seenIds = movies.map((movie) => movie.id).toSet();
        final newMovies = <Movie>[];
        for (final movie in paginatedMovies.movies) {
          if (seenIds.add(movie.id)) {
            newMovies.add(movie);
          }
        }
        emit(
          state.copyWith(
            paginationStatus: PaginationStatus.idle,
            currentPage: paginatedMovies.page,
            movies: [...movies, ...newMovies],
            totalPages: paginatedMovies.totalPages,
            totalResults: paginatedMovies.totalResults,
          ),
        );
      case ResultFailure(error: final failure):
        emit(
          state.copyWith(
            paginationStatus: PaginationStatus.failure,
            paginationFailureMessage: failure.message,
          ),
        );
    }
  }
}
