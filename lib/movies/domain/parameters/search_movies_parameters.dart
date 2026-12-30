import 'package:equatable/equatable.dart';

class SearchMoviesParameters extends Equatable {
  final String query;
  final int page;

  const SearchMoviesParameters({required this.query, this.page = 1});

  @override
  List<Object?> get props => [query, page];
}
