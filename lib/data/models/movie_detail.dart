import '../../domain/models/genre.dart';
import 'cast.dart';

class MovieDetail {
  final String title;
  final String overview;
  final String releaseDate;
  final int rentime;
  final double voteAverage;
  final int voteCount;
  final List<String> images;
  final List<Cast> cast;
  final List<Genre> genres;
  final List<String> videos;

  MovieDetail({
    required this.title,
    required this.overview,
    required this.releaseDate,
    required this.rentime,
    required this.voteAverage,
    required this.voteCount,
    required this.images,
    required this.cast,
    required this.genres,
    required this.videos,
  });
}
