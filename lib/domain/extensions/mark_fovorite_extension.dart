import '../models/movie.dart';

extension MarkFovoriteExtension on List<Movie> {
  List<Movie> markAsFavorite(List<int> myFavorite) {
    return map(
      (e) {
        if (myFavorite.contains(e.id)) {
          return e.copyWith(isFavorite: true);
        }
        return e;
      },
    ).toList();
  }
}
