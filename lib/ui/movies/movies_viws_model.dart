import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'movies_viws_model.g.dart';

enum MoviesViewEnum { byCategory, bySearch, byGenre }

@riverpod
class MoviesViwsModel extends _$MoviesViwsModel {
  @override
  MoviesViewEnum build() => MoviesViewEnum.byCategory;

  Future<void> changeView(MoviesViewEnum view) async {
    state = view;
    await Future.delayed(Duration(milliseconds: 200));
  }
}
