import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../command/remove_favorito_command.dart';
import '../command/save_favorite_command.dart';

part 'movie_card_view_model.g.dart';

@riverpod
class MovieCardViewModel extends _$MovieCardViewModel {
  @override
  void build(Key key, int movieId) {}

  void addOrRemoveFavorite({
    required int id,
    required String title,
    required String posterPath,
    required int year,
    required bool favorite,
  }) {
    if (favorite) {
      ref
          .read(saveFavoriteCommandProvider(key, movieId).notifier)
          .execute(id: id, title: title, posterPath: posterPath, year: year);
    } else {
      ref.read(removeFavoritoCommandProvider(key, movieId).notifier).execute();
    }
  }
}
