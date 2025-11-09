import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'movies_view_model.dart';
import 'widgtes/genres_box.dart';
import 'widgtes/movies_appbar.dart';
import 'widgtes/movies_by_category.dart';
import 'widgtes/movies_by_gender.dart';
import 'widgtes/movies_by_search.dart';

class MoviesScreen extends ConsumerStatefulWidget {
  const MoviesScreen({super.key});

  @override
  ConsumerState<MoviesScreen> createState() => _MoviesSreenState();
}

class _MoviesSreenState extends ConsumerState<MoviesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(moviesViwsModelProvider.notifier).fetchMoviesByCategory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final moviesViewModel = ref.watch(moviesViwsModelProvider);

    return CustomScrollView(
      slivers: [
        MoviesAppbar(),
        SliverToBoxAdapter(
          child: Container(
            margin: EdgeInsets.only(top: 22),
            child: GenresBox(),
          ),
        ),
        SliverToBoxAdapter(
          child: switch (moviesViewModel) {
            MoviesViewEnum.byCategory => MoviesByCategory(),
            MoviesViewEnum.bySearch => MoviesBySearch(),
            MoviesViewEnum.byGenre => MoviesByGender(),
          },
        ),
      ],
    );
  }
}
