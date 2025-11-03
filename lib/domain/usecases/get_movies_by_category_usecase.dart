import '../../core/result.dart';
import '../../data/repositories/tmdb/tmdb_repository.dart';
import '../models/movie.dart';
import '../models/movies_by_category.dart';

class GetMoviesByCategoryUsecase {
  final TmdbRepository _tmdbRepository;
  // final MoviesRepository _moviesRepository;

  GetMoviesByCategoryUsecase({
    required TmdbRepository tmdbRepository,
    // required MoviesRepository moviesRepository,
  }) : _tmdbRepository = tmdbRepository;
  //  _moviesRepository = moviesRepository;

  Future<Result<MoviesByCategory>> execute() async {
    final results = await Future.wait([
      // _moviesRepository.getMyFavoritesMovies(),
      _tmdbRepository.getPopularMovies(),
      _tmdbRepository.getTopRatedMovies(),
      _tmdbRepository.getNowPlayingMovies(),
      _tmdbRepository.getUpcomingMovies(),
    ]);

    if (results case [
      // Success<List<FavoriteMovie>>(value: final favorites),
      Success<List<Movie>>(value: final popular),
      Success<List<Movie>>(value: final topRated),
      Success<List<Movie>>(value: final nowPlaying),
      Success<List<Movie>>(value: final upcoming),
    ]) {
      // final favoritesIDs = favorites.map((f) => f.id).toList();

      return Success(
        MoviesByCategory(
          popular: popular,
          topRated: topRated,
          nowPlaying: nowPlaying,
          upcoming: upcoming,
        ),
      );
    }

    return Failure(Exception('Erro ao buscar categrias de filmes'));
  }
}
