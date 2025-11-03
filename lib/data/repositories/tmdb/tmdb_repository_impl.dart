import 'dart:developer';

import 'package:cinebox/domain/models/movie.dart';
import 'package:dio/dio.dart';

import '../../../core/result.dart';
import '../../exeptions/data_exception.dart';
import '../../mappers/movie_mappers.dart';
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
}
