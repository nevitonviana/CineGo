import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/result.dart';
import '../../../data/services/services_providers.dart';
import '../../../domain/models/movie.dart';

part 'search_movies_by_name_command.g.dart';

@riverpod
class SearchMoviesByNameCommand extends _$SearchMoviesByNameCommand {
  @override
  AsyncValue<List<Movie>> build() => AsyncLoading();

  Future<void> execute(String name) async {
    state = AsyncLoading();
    final searchMovieUC = ref.read(getMoviesByNameUsecasaProvider);
    final result = await searchMovieUC.execute(genreId: name);

    state = switch (result) {
      Success(:final value) => AsyncData(value),
      Failure() => AsyncError(
        Exception('Erro ao buscar filmes'),
        StackTrace.current,
      ),
    };
  }
}
