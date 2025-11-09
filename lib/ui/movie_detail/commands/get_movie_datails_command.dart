import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/result.dart';
import '../../../data/models/movie_detail.dart';
import '../../../data/repositories/repositores_providers.dart';

part 'get_movie_datails_command.g.dart';

@riverpod
class GetMovieDatailsCommand extends _$GetMovieDatailsCommand {
  @override
  AsyncValue<MovieDetail?> build() => AsyncLoading();

  Future<void> execute({required int movieId}) async {
    final result = await ref
        .read(tmdbRepositoryProvider)
        .getMovieDetail(movieId: movieId);

    state = switch (result) {
      Success(:final value) => AsyncData(value),
      Failure() => AsyncError(
        Exception('Error ao busca detalhes do filme'),
        StackTrace.current,
      ),
    };
  }
}
