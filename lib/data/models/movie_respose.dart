import 'package:json_annotation/json_annotation.dart';

import 'movie_item.dart';

part 'movie_respose.g.dart';

@JsonSerializable()
class MovieResponse {
  final int page;
  final List<MovieItem> results;
  final int? totalResults;
  final int? totalpages;

  MovieResponse({
    required this.page,
    required this.results,
    this.totalResults,
    this.totalpages,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MovieResponseToJson(this);
}
