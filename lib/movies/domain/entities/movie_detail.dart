import 'package:clean_architecture/movies/domain/entities/genres.dart';
import 'package:equatable/equatable.dart';

class MovieDetail extends Equatable {
  final int id;
  final List<Genres> genres;
  final String overview;
  final String releaseDate;
  final String backdropPath;
  final int runtime;
  final String title;
  final double voteAverage;

  const MovieDetail({
    required this.id,
    required this.overview,
    required this.releaseDate,
    required this.backdropPath,
    required this.runtime,
    required this.title,
    required this.voteAverage,
    required this.genres,
  });

  @override
  List<Object?> get props => [
    id,
    overview,
    releaseDate,
    backdropPath,
    runtime,
    title,
    voteAverage,
    genres,
  ];
}
