import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'get_favorites_command.dart';

part 'favorites_view_model.g.dart';

class FavoritesViewModel {
  final GetFavoritesCommand _getFavoritesCommand;

  FavoritesViewModel({required GetFavoritesCommand getFavoritesCommand})
    : _getFavoritesCommand = getFavoritesCommand;

  Future<void> fetchFavorite() => _getFavoritesCommand.execute();
}

@riverpod
FavoritesViewModel favoritesViewModel(Ref ref) => FavoritesViewModel(
  getFavoritesCommand: ref.read(getFavoritesCommandProvider.notifier),
);
