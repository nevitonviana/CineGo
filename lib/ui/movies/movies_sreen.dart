import 'package:cinebox/ui/movies/movies_view_model.dart';
import 'package:cinebox/ui/movies/widgtes/movies_by_category.dart';
import 'package:cinebox/ui/movies/widgtes/movies_by_gender.dart';
import 'package:cinebox/ui/movies/widgtes/movies_by_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgtes/genres_box.dart';
import 'widgtes/movies_appbar.dart';

class MoviesSreen extends ConsumerStatefulWidget {
  const MoviesSreen({super.key});

  @override
  ConsumerState<MoviesSreen> createState() => _MoviesSreenState();
}

class _MoviesSreenState extends ConsumerState<MoviesSreen> {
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
