import 'package:equatable/equatable.dart';

class MovieRecommendationsParameters extends Equatable {
  final int movieId;

  const MovieRecommendationsParameters({required this.movieId});

  @override
  List<Object?> get props => [movieId];
}
