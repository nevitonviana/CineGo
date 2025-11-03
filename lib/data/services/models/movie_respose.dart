import 'package:json_annotation/json_annotation.dart';

import 'movie_item.dart';

part 'movie_respose.g.dart';

@JsonSerializable()
class MovieRespose {
  final int page;
  final List<MovieItem> results;
  final int totalResults;
  final int totalPages;

  MovieRespose({
    required this.page,
    required this.results,
    required this.totalResults,
    required this.totalPages,
  });

  factory MovieRespose.fromJson(Map<String, dynamic> json) =>
      _$MovieResposeFromJson(json);

  Map<String, dynamic> toJson() => _$MovieResposeToJson(this);
}
