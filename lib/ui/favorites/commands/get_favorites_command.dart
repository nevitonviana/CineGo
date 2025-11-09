import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/result.dart';
import '../../../data/repositories/repositores_providers.dart';
import '../../../domain/models/favorite_movie.dart';

part 'get_favorites_command.g.dart';

@riverpod
class GetFavoritesCommand extends _$GetFavoritesCommand {
  @override
  AsyncValue<List<FavoriteMovie>> build() => AsyncLoading();

  Future<void> execute() async {
    final repo = ref.read(moviesRepositoryProvider);
    final result = await repo.getMyFavoritesMovies();

    state = switch (result) {
      Success(:final value) => AsyncData(value),
      Failure() => AsyncError(
        Exception('Erro ao buscar filmes favoritos'),
        StackTrace.current,
      ),
    };
  }
}
