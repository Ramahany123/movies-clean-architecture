import 'package:clean_architecture/movies/domain/entities/recommendations.dart';

class RecommendationsModel extends Recommendations {
  const RecommendationsModel({required super.id, required super.backdropPath});

  factory RecommendationsModel.fromJson(json) {
    return RecommendationsModel(
      id: json["id"],
      backdropPath: json["backdrop_path"],
    );
  }
}
