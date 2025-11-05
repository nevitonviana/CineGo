import '../../core/result.dart';
import '../../data/repositories/tmdb/tmdb_repository.dart';
import '../models/movie.dart';

class GetMoviesByNameUsecasa {
  final TmdbRepository _tmdbRepository;

  GetMoviesByNameUsecasa({required TmdbRepository tmdbRepository})
    : _tmdbRepository = tmdbRepository;

  Future<Result<List<Movie>>> execute({required String query}) async {
    final moviesBySearchResult = await _tmdbRepository.searchMovies(
      query: query,
    );
    return moviesBySearchResult;
  }
}
