import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgtes/movies_appbar.dart';

class MoviesSreen extends ConsumerStatefulWidget {
  const MoviesSreen({super.key});

  @override
  ConsumerState<MoviesSreen> createState() => _MoviesSreenState();
}

class _MoviesSreenState extends ConsumerState<MoviesSreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        MoviesAppbar(),
      ],
    );
  }
}
