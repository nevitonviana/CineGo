import 'package:cinebox/domain/extensions/mark_fovorite_extension.dart';

import '../../core/result.dart';
import '../../data/repositories/movies/movies_repository.dart';
import '../../data/repositories/tmdb/tmdb_repository.dart';
import '../models/favorite_movie.dart';
import '../models/movie.dart';

class GetMoviesByNameUsecasa {
  final TmdbRepository _tmdbRepository;
  final MoviesRepository _moviesRepository;

  GetMoviesByNameUsecasa({
    required TmdbRepository tmdbRepository,
    required MoviesRepository moviesRepository,
  }) : _tmdbRepository = tmdbRepository,
       _moviesRepository = moviesRepository;

  Future<Result<List<Movie>>> execute({required String genreId}) async {
    final result = Future.wait(
      [
        _moviesRepository.getMyFavoritesMovies(),
        _tmdbRepository.searchMovies(query: genreId),
      ],
    );

    if (result case [
      Success<List<FavoriteMovie>>(value: final favorites),
      Success<List<Movie>>(value: final moviByGenre),
    ]) {
      final favoritesIDs = favorites.map((f) => f.id).toList();
      return Success(moviByGenre.markAsFavorite(favoritesIDs));
    }

    return Failure(Exception('error ao busca filmes por nome'));
  }
}
