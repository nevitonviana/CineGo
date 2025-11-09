import '../../../core/result.dart';
import '../../../domain/models/genre.dart';
import '../../../domain/models/movie.dart' show Movie;
import '../../models/movie_detail.dart';

abstract interface class TmdbRepository {
  Future<Result<List<Movie>>> getPopularMovies({
    String language,
    int page,
  });

  Future<Result<List<Movie>>> getTopRatedMovies({
    String language,
    int page,
  });

  Future<Result<List<Movie>>> getNowPlayingMovies({
    String language,
    int page,
  });

  Future<Result<List<Movie>>> getUpcomingMovies({
    String language,
    int page,
  });

  Future<Result<List<Genre>>> getGenres();

  Future<Result<List<Movie>>> getMoviesByGenres({
    required int genreId,
  });

  Future<Result<List<Movie>>> searchMovies({required String query});

  Future<Result<MovieDetail>> getMovieDetail({required int movieId});
}
