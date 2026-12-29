final class AppConfig {
  final String tmdbReadToken;

  const AppConfig._({required this.tmdbReadToken});

  factory AppConfig.fromEnvironment() {
    const token = String.fromEnvironment('TMDB_READ_TOKEN');
    return AppConfig._(tmdbReadToken: token.trim());
  }

  bool get hasTmdbReadToken => tmdbReadToken.isNotEmpty;
}
