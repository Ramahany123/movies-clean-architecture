class ApiEndpoints {
  static const baseUrl = "https://api.themoviedb.org/3/";
  static const nowPlayingMovies = "movie/now_playing";
  static const popularMovies = "movie/popular";
  static const topRatedMovies = "movie/top_rated";
  static movieDetail(int movieId) => "movie/$movieId";
  static movieRecommendations(int movieId) => "movie/$movieId/recommendations";
  static const searchMovies = "search/movie";
}
