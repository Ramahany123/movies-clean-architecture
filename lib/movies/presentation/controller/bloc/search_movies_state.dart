part of 'search_movies_bloc.dart';

/// Distinguishes omitted `copyWith` arguments from explicit `null`, so nullable
/// messages can be preserved or cleared.
const Object _unset = Object();

enum PrimaryStatus { initial, loading, success, failure }

enum PaginationStatus { idle, loading, failure }

/// Movie search presentation state.
///
/// Invariants:
/// - [query] is the last submitted, trimmed query; empty only in the initial
///   state and non-empty on success.
/// - [movies] is empty unless [primaryStatus] is success.
/// - [currentPage] is the last successfully loaded page, never the requested one.
/// - [paginationStatus] is idle unless [primaryStatus] is success.
/// - [message] is set only for validation or first-page failure.
/// - [paginationFailureMessage] is set only when [paginationStatus] is failure.
/// - [totalPages] and [totalResults] describe the last successful response.
final class SearchMoviesState extends Equatable {
  final String query;

  final List<Movie> movies;

  final PrimaryStatus primaryStatus;

  final String? message;

  final PaginationStatus paginationStatus;

  final String? paginationFailureMessage;

  final int currentPage;

  final int totalPages;

  final int totalResults;

  bool get isQueryEmpty => query.trim().isEmpty;

  /// Whether a successful search returned no movies.
  bool get hasNoResults =>
      primaryStatus == PrimaryStatus.success && movies.isEmpty;

  /// Whether the state is a successful search with a non-empty query.
  bool get hasSuccessfulSearch =>
      !isQueryEmpty && primaryStatus == PrimaryStatus.success;

  bool get hasMore => currentPage < totalPages;

  /// Whether loading another page is allowed; blocks duplicates and auto-retry.
  bool get canLoadMore =>
      hasSuccessfulSearch &&
      hasMore &&
      paginationStatus == PaginationStatus.idle;

  /// Whether a failed load-more request can be retried.
  bool get canRetryPagination =>
      hasSuccessfulSearch &&
      paginationStatus == PaginationStatus.failure &&
      hasMore;

  /// Creates a state; defaults represent the initial state.
  SearchMoviesState({
    this.query = "",
    this.primaryStatus = PrimaryStatus.initial,
    this.message,
    this.paginationStatus = PaginationStatus.idle,
    this.paginationFailureMessage,
    this.currentPage = 0,
    this.totalPages = 0,
    this.totalResults = 0,
    List<Movie> movies = const [],
  }) : movies = List<Movie>.unmodifiable(movies);

  /// Copies with replaced fields; omit a message to keep it, pass `null` to
  /// clear it.
  SearchMoviesState copyWith({
    String? query,
    List<Movie>? movies,
    PrimaryStatus? primaryStatus,
    Object? message = _unset,
    PaginationStatus? paginationStatus,
    Object? paginationFailureMessage = _unset,
    int? currentPage,
    int? totalPages,
    int? totalResults,
  }) => SearchMoviesState(
    query: query ?? this.query,
    movies: movies ?? this.movies,
    primaryStatus: primaryStatus ?? this.primaryStatus,

    message: identical(message, _unset) ? this.message : message as String?,

    paginationStatus: paginationStatus ?? this.paginationStatus,

    paginationFailureMessage: identical(paginationFailureMessage, _unset)
        ? this.paginationFailureMessage
        : paginationFailureMessage as String?,

    currentPage: currentPage ?? this.currentPage,
    totalPages: totalPages ?? this.totalPages,
    totalResults: totalResults ?? this.totalResults,
  );

  @override
  List<Object?> get props => [
    query,
    primaryStatus,
    message,
    paginationStatus,
    paginationFailureMessage,
    currentPage,
    totalPages,
    totalResults,
    movies,
  ];
}
