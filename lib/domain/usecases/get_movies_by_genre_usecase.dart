import '../../core/result.dart';
import '../../data/repositories/tmdb/tmdb_repository.dart';
import '../models/movie.dart';

class GetMoviesByGenreUsecase {
  final TmdbRepository _tmdbRepository;

  GetMoviesByGenreUsecase({required TmdbRepository tmdbRepository})
    : _tmdbRepository = tmdbRepository;

  Future<Result<List<Movie>>> execute({required int genreId}) async {
    final moviesByGerneResult = await _tmdbRepository.getMoviesByGenres(
      genreId: genreId,
    );
    return moviesByGerneResult;
  }
}
