import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/result.dart';
import '../../../data/repositories/repositores_providers.dart';
import 'favorite_movie_command.dart';

part 'remove_favorito_command.g.dart';

@riverpod
class RemoveFavoritoCommand extends _$RemoveFavoritoCommand {
  @override
  AsyncValue<int> build(Key key, int movieId) => AsyncData(movieId);

  Future<void> execute() async {
    final favoriteMovieCommand = ref.read(
      favoriteMovieCommandProvider(movieId).notifier,
    )..setFavorite(false);

    final repo = ref.read(moviesRepositoryProvider);
    final result = await repo.deleteFavoriteMovie(movieId);
    switch (result) {
      case Success():
        log('filme $movieId deletado do favorito');
      case Failure(:final error):
        favoriteMovieCommand.setFavorite(true);
        state = AsyncError(error, StackTrace.current);
    }
  }
}
