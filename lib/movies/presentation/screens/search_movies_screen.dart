import 'package:clean_architecture/core/routes/app_routes.dart';
import 'package:clean_architecture/core/utils/service_locator.dart';
import 'package:clean_architecture/movies/presentation/components/movie_search_bar.dart';
import 'package:clean_architecture/movies/presentation/components/search_results_list.dart';
import 'package:clean_architecture/movies/presentation/components/search_state_views.dart';
import 'package:clean_architecture/movies/presentation/controller/bloc/search_movies_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SearchMoviesScreen extends StatelessWidget {
  const SearchMoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SearchMoviesBloc>(),
      child: const _SearchMoviesView(),
    );
  }
}

class _SearchMoviesView extends StatelessWidget {
  const _SearchMoviesView();
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SearchMoviesBloc>();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            MovieSearchBar(
              onBack: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.goNamed(AppRoutes.moviesScreen);
                }
              },
              onSubmitted: (String query) =>
                  bloc.add(SearchSubmittedEvent(query: query)),
              onClear: () => bloc.add(const SearchClearedEvent()),
            ),
            Expanded(
              child: BlocBuilder<SearchMoviesBloc, SearchMoviesState>(
                builder: (context, state) {
                  return switch (state.primaryStatus) {
                    PrimaryStatus.initial => SearchInitialView(
                      message: state.message ?? '',
                    ),

                    PrimaryStatus.loading => const SearchLoadingView(),

                    PrimaryStatus.failure => SearchErrorView(
                      message: state.message ?? 'Failed to search movies.',
                      onRetry: () =>
                          bloc.add(const SearchRetryRequestedEvent()),
                    ),

                    PrimaryStatus.success =>
                      state.hasNoResults
                          ? SearchEmptyView(query: state.query)
                          : SearchResultsList(
                              key: ValueKey(state.query),
                              movies: state.movies,
                              onMovieTap: (int id) => context.pushNamed(
                                AppRoutes.movieDetails,
                                extra: id,
                              ),
                              canLoadMore: state.canLoadMore,
                              onLoadMore: () =>
                                  bloc.add(LoadMoreRequestedEvent()),
                              footer: _buildPaginationFooter(
                                context,
                                state.paginationStatus,
                                canLoadMore: state.canLoadMore,
                                failureMessage: state.paginationFailureMessage,
                              ),
                            ),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget? _buildPaginationFooter(
    BuildContext context,
    PaginationStatus status, {
    required bool canLoadMore,
    String? failureMessage,
  }) {
    final bloc = context.read<SearchMoviesBloc>();

    return switch (status) {
      //To Handle if there is a lot of duplicate movies,
      //so automatic loading doesn't fire alot
      PaginationStatus.idle when canLoadMore => Center(
        child: TextButton(
          onPressed: () => bloc.add(const LoadMoreRequestedEvent()),
          child: const Text('Load more'),
        ),
      ),

      PaginationStatus.idle => null,

      PaginationStatus.loading => const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      ),

      PaginationStatus.failure => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              failureMessage ?? 'Failed to load more movies.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            TextButton.icon(
              onPressed: () => bloc.add(const LoadMoreRetryRequestedEvent()),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    };
  }
}
