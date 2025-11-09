import 'dart:developer';

import 'package:dio/dio.dart';

import '../../../core/result.dart';
import '../../../domain/models/genre.dart';
import '../../../domain/models/movie.dart';
import '../../exeptions/data_exception.dart';
import '../../mappers/movie_mappers.dart';
import '../../models/cast.dart';
import '../../models/movie_detail.dart';
import '../../services/tmdb/tmdb_service.dart';
import './tmdb_repository.dart';

class TmdbRepositoryImpl implements TmdbRepository {
  final TmdbService _tmdbService;

  TmdbRepositoryImpl({required TmdbService tmdbService})
    : _tmdbService = tmdbService;

  @override
  Future<Result<List<Movie>>> getPopularMovies({
    String language = 'pt-BR',
    int page = 1,
  }) async {
    try {
      final moviesData = await _tmdbService.getPopularMovies(
        language: language,
        page: page,
      );
      return Success(MovieMappers.mapToMovies(moviesData));
    } on DioException catch (e, s) {
      log('Error ao buscar filmes populares', error: e, stackTrace: s);
      return Failure(
        DataException(message: 'Erro ao buscar filmes populares'),
      );
    }
  }

  @override
  Future<Result<List<Movie>>> getNowPlayingMovies({
    String language = 'pt-BR',
    int page = 1,
  }) async {
    try {
      final moviesData = await _tmdbService.getNowPlaying(
        language: language,
        page: page,
      );
      return Success(MovieMappers.mapToMovies(moviesData));
    } on DioException catch (e, s) {
      log('Error ao buscar filmes populares', error: e, stackTrace: s);
      return Failure(
        DataException(message: 'Erro ao buscar filmes populares'),
      );
    }
  }

  @override
  Future<Result<List<Movie>>> getTopRatedMovies({
    String language = 'pt-BR',
    int page = 1,
  }) async {
    try {
      final moviesData = await _tmdbService.getTopRagedMovies(
        language: language,
        page: page,
      );
      return Success(MovieMappers.mapToMovies(moviesData));
    } on DioException catch (e, s) {
      log('Error ao buscar filmes populares', error: e, stackTrace: s);
      return Failure(
        DataException(message: 'Erro ao buscar filmes populares'),
      );
    }
  }

  @override
  Future<Result<List<Movie>>> getUpcomingMovies({
    String language = 'pt-BR',
    int page = 1,
  }) async {
    try {
      final moviesData = await _tmdbService.getUpComingMoves(
        language: language,
        page: page,
      );
      return Success(MovieMappers.mapToMovies(moviesData));
    } on DioException catch (e, s) {
      log('Error ao buscar filmes populares', error: e, stackTrace: s);
      return Failure(
        DataException(message: 'Erro ao buscar filmes populares'),
      );
    }
  }

  @override
  Future<Result<List<Genre>>> getGenres() async {
    try {
      final data = await _tmdbService.getMoviesGenres();
      final genres = data.genres
          .map(
            (g) => Genre(id: g.id, name: g.name),
          )
          .toList();
      return Success(genres);
    } on DioException catch (e, s) {
      log('Erro ao buscar generos', error: e, stackTrace: s);
      return Failure(DataException(message: 'Erro ao buscar generos'));
    }
  }

  @override
  Future<Result<List<Movie>>> getMoviesByGenres({required int genreId}) async {
    try {
      final data = await _tmdbService.discoverMovies(
        withGenres: genreId.toString(),
      );
      return Success(MovieMappers.mapToMovies(data));
    } on DioException catch (e, s) {
      log(
        'Erro ao busca filmes por generos',
        error: e,
        stackTrace: s,
      );
      return Failure(
        DataException(message: 'Erro ao buscar filmes por generos'),
      );
    }
  }

  @override
  Future<Result<List<Movie>>> searchMovies({required String query}) async {
    try {
      final data = await _tmdbService.searchMovies(query: query);
      return Success(MovieMappers.mapToMovies(data));
    } on DioException catch (e, s) {
      log('Erro ao buscar filmes por nome', error: e, stackTrace: s);
      return Failure(
        DataException(message: 'Erro ao buscar filmes por nome'),
      );
    }
  }

  @override
  Future<Result<MovieDetail>> getMovieDetail({required int movieId}) async {
    final response = await _tmdbService.getMovieDetails(
      movieId,
      appendToResponse: 'credits, videos,recommendations,release_dates,images',
    );

    final movieDetail = MovieDetail(
      title: response.title,
      overview: response.overview,
      releaseDate: response.releaseDate,
      rentime: response.runtime,
      voteAverage: response.voteAverage,
      voteCount: response.voteCount,
      images: response.images.backdrops
          .map((e) => 'https://image.tmdb.org/t/p/w342${e.filePath}')
          .toList(),
      cast: response.credits.cast
          .map(
            (e) => Cast(
              name: e.name,
              character: e.character,
              profilePath: e.profilePath,
            ),
          )
          .toList(),
      genres: response.genres
          .map((e) => Genre(id: e.id, name: e.name))
          .toList(),
      videos: response.videos.results.map((e) => e.key).toList(),
    );

    return Success(movieDetail);
  }
}
