import 'package:cinebox/core/result.dart';
import 'package:cinebox/data/services/tmdb/tmdb_service.dart';
import 'package:cinebox/domain/models/movie.dart';

abstract interface class TmdbRepository {
  final TmdbService _tmdbService;

  TmdbRepository({required TmdbService tmdbService})
    : _tmdbService = tmdbService;

  Future<Result<List<Movie>>> getPopularMovies({
    String language = 'pt-BR',
    int page = 1,
  }) async {
    final moviesData = await _tmdbService.getPopularMovies(
      language: language,
      page: page,
    );
  }
}
