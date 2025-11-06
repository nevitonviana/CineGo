import 'dart:developer';

import 'package:cinebox/data/exeptions/data_exception.dart';
import 'package:cinebox/data/models/save_favorite_movie.dart';
import 'package:dio/dio.dart';

import '../../../core/result.dart';
import '../../../domain/models/favorite_movie.dart';
import '../../services/movies/movies_service.dart';
import './movies_repository.dart';

class MoviesRepositoryImpl implements MoviesRepository {
  final MoviesService _moviesService;

  MoviesRepositoryImpl({required MoviesService moviesService})
    : _moviesService = moviesService;

  @override
  Future<Result<List<FavoriteMovie>>> getMyFavoritesMovies() async {
    try {
      final respose = await _moviesService.getMyFavoritesMovies();
      final favorite = respose
          .map(
            (e) => FavoriteMovie(
              id: e.movieId,
              title: e.title,
              posterPath: e.posterUrl,
              year: e.year,
            ),
          )
          .toList();
      return Success(favorite);
    } on DioException catch (e, s) {
      log('erro ao busca os filmes favoritos', error: e, stackTrace: s);
      return Failure(
        DataException(message: 'error ao busca os filmes favoritos'),
      );
    }
  }

  @override
  Future<Result<Unit>> deleteFavoriteMovie(int movieId) async {
    try {
      await _moviesService.deleteFavoteMovie(movieId);
      return successOfUnit();
    } on DioException catch (e, s) {
      log('Error ao deleta favorito', error: e, stackTrace: s);
      return Failure(
        Exception(DataException(message: 'Erro ao deletar favorito')),
      );
    }
  }

  @override
  Future<Result<Unit>> saveFavoriteMovie(FavoriteMovie favoriteMovie) async {
    try {
      await _moviesService.saveFavoriteMovie(
        SaveFavoriteMovie(
          movieId: favoriteMovie.id,
          posterUrl: favoriteMovie.posterPath,
          title: favoriteMovie.title,
          year: favoriteMovie.year,
        ),
      );
      return successOfUnit();
    } on DioException catch (e, s) {
      log('erro ao salvar p filme no favorito', error: e, stackTrace: s);
      return Failure(DataException(message: 'Erro ao salvar p filme favorito'));
    }
  }
}
