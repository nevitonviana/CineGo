import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'commands/get_movie_datails_command.dart';

part 'movie_detail_view_model.g.dart';

class MovieDetailViewModel {
  final GetMovieDatailsCommand _movieDatailsCommand;

  MovieDetailViewModel({required GetMovieDatailsCommand movieDatailsCommand})
    : _movieDatailsCommand = movieDatailsCommand;

  Future<void> fetchMovieDetails(int movieId) async =>
      _movieDatailsCommand.execute(movieId: movieId);
}

@riverpod
MovieDetailViewModel movieDetailCiewModel(Ref ref) {
  return MovieDetailViewModel(
    movieDatailsCommand: ref.read(getMovieDatailsCommandProvider.notifier),
  );
}
