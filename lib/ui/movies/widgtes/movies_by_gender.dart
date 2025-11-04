import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'movies_box.dart';

class MoviesByGender extends ConsumerStatefulWidget {
  const MoviesByGender({super.key});

  @override
  ConsumerState<MoviesByGender> createState() => _MoviesByGenderState();
}

class _MoviesByGenderState extends ConsumerState<MoviesByGender> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 130),
      child: MoviesBox(
        vertical: true,
        title: 'Filmes Encontrados',
        movies: [],
      ),
    );
  }
}
