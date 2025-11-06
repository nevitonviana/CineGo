import 'dart:developer';

import 'package:cinebox/data/exeptions/data_exception.dart';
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
}
