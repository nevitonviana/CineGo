import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/result.dart';
import '../../../data/repositories/repositores_providers.dart';
import '../../../domain/models/genre.dart';

part 'get_genres_command.g.dart';

@riverpod
class GetGenresCommand extends _$GetGenresCommand {
  @override
  Future<List<Genre>> build() async {
    final resulr = await ref.read(tmdbRepositoryProvider).getGenres();

    return switch (resulr) {
      Success(:final value) => value,
      Failure() => [],
    };
  }
}
