import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/result.dart';
import '../../../data/repositories/repositores_providers.dart';
import '../../../domain/models/favorite_movie.dart';
import 'favorite_movie_command.dart';

part 'save_favorite_command.g.dart';

@riverpod
class SaveFavoriteCommand extends _$SaveFavoriteCommand {
  @override
  AsyncValue<int> build(Key key, int movieId) => AsyncData(movieId);

  Future<void> execute({
    required int id,
    required String title,
    required String posterPath,
    required int year,
  }) async {
    final favoriteMovieCommand = ref.read(
      favoriteMovieCommandProvider(id).notifier,
    )..setFavorite(true);

    final repo = ref.read(moviesRepositoryProvider);
    final result = await repo.saveFavoriteMovie(
      FavoriteMovie(id: id, title: title, posterPath: posterPath, year: year),
    );

    switch (result) {
      case Success():
        log('favorite adiciona com sucesso!');
      case Failure(:final error):
        favoriteMovieCommand.setFavorite(false);
        state = AsyncError(error, StackTrace.current);
    }
  }
}
