import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/repositores_providers.dart';
import 'get_movies_by_category_usecase.dart';
import 'get_movies_by_genre_usecase.dart';

part 'usecases_providers.g.dart';

@riverpod
GetMoviesByCategoryUsecase getMoviesByCategoryUsecase(Ref ref) {
  return GetMoviesByCategoryUsecase(
    tmdbRepository: ref.read(tmdbRepositoryProvider),
    moviesRepository: ref.read(moviesRepositoryProvider),
  );
}

@riverpod
GetMoviesByGenreUsecase getMoviesByGenreUsecase(Ref ref) =>
    GetMoviesByGenreUsecase(
      tmdbRepository: ref.read(tmdbRepositoryProvider),
      moviesRepository: ref.read(moviesRepositoryProvider),
    );
