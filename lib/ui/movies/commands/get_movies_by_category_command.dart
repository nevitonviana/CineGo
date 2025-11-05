import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/result.dart';
import '../../../domain/models/movies_by_category.dart';
import '../../../domain/usecases/usecases_providers.dart';

part 'get_movies_by_category_command.g.dart';

@riverpod
class GetMoviesByCategoryCommand extends _$GetMoviesByCategoryCommand {
  @override
  AsyncValue<MoviesByCategory?> build() {
    return const AsyncData(null);
  }

  Future<void> execute() async {
    state = AsyncLoading();
    final getMoviesBycategoryUC = ref.read(getMoviesByCategoryUsecaseProvider);
    final result = await getMoviesBycategoryUC.execute();

    state = switch (result) {
      Success(value: final movidesByCategory) => AsyncData(movidesByCategory),
      Failure() => AsyncError('Erro ao buscar filmes', StackTrace.current),
    };
  }
}
