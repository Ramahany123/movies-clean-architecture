import 'package:clean_architecture/core/routes/app_routes.dart';
import 'package:clean_architecture/movies/presentation/screens/movie_detail_screen.dart';
import 'package:clean_architecture/movies/presentation/screens/movies_screen.dart';
import 'package:clean_architecture/movies/presentation/screens/search_movies_screen.dart';
import 'package:go_router/go_router.dart';

class RouterGenerationConfig {
  static final goRouter = GoRouter(
    initialLocation: AppRoutes.moviesScreen,
    routes: [
      GoRoute(
        path: AppRoutes.moviesScreen,
        name: AppRoutes.moviesScreen,
        builder: (context, state) => const MoviesScreen(),
      ),
      GoRoute(
        path: AppRoutes.movieDetails,
        name: AppRoutes.movieDetails,
        builder: (context, state) {
          int id = state.extra as int;
          return MovieDetailScreen(id: id);
        },
      ),
      GoRoute(
        path: AppRoutes.searchMovies,
        name: AppRoutes.searchMovies,
        builder: (context, state) => const SearchMoviesScreen(),
      ),
    ],
  );
}
