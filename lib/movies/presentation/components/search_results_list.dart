import 'package:clean_architecture/movies/domain/entities/movie.dart';
import 'package:clean_architecture/movies/presentation/components/search_movie_item.dart';
import 'package:flutter/material.dart';

class SearchResultsList extends StatefulWidget {
  final List<Movie> movies;
  final void Function(int movieId) onMovieTap;
  final bool canLoadMore;
  final VoidCallback onLoadMore;
  final Widget? footer;

  const SearchResultsList({
    super.key,
    required this.movies,
    required this.onMovieTap,
    required this.canLoadMore,
    required this.onLoadMore,
    this.footer,
  });

  @override
  State<SearchResultsList> createState() => _SearchResultsListState();
}

class _SearchResultsListState extends State<SearchResultsList> {
  static const double _loadMoreThreshold = 300;

  final _scrollController = ScrollController(keepScrollOffset: false);

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_checkIfMoreContentIsNeeded);

    // This handles the situation where the first page doesn't provide enough content to scroll.
    _schedulePaginationCheck();
  }

  @override
  void didUpdateWidget(covariant SearchResultsList oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Check again when additional movies arrive.
    if (widget.movies.length > oldWidget.movies.length) {
      _schedulePaginationCheck();
    }
  }

  void _schedulePaginationCheck() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _checkIfMoreContentIsNeeded();
    });
  }

  void _checkIfMoreContentIsNeeded() {
    //1. The BLoC allows another pagination request.
    //2. The controller is attached to a scrollable widget.
    if (!widget.canLoadMore || !_scrollController.hasClients) {
      return;
    }

    final position = _scrollController.position;

    //make sure dimensions are calculated
    if (!position.hasContentDimensions) return;

    if (position.extentAfter < _loadMoreThreshold) {
      widget.onLoadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: widget.movies.length + (widget.footer == null ? 0 : 1),
      itemBuilder: (context, index) {
        if (index == widget.movies.length) {
          return widget.footer;
        }

        final movie = widget.movies[index];

        return SearchMovieItem(
          movie: movie,
          onTap: () => widget.onMovieTap(movie.id),
        );
      },
      separatorBuilder: (_, _) => const SizedBox(height: 12),
    );
  }
}
