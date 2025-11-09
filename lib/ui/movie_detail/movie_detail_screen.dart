import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinebox/ui/movie_detail/widgets/rationg_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/themes/colors.dart';
import '../core/themes/text_styles.dart';
import 'widgets/cast_box.dart';
import 'widgets/movie_trailer.dart';

class MovieDetailScreen extends ConsumerStatefulWidget {
  const MovieDetailScreen({super.key});

  @override
  ConsumerState<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends ConsumerState<MovieDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 24,
          children: [
            SizedBox(
              height: 278,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsetsGeometry.all(2),
                    child: CachedNetworkImage(
                      imageUrl:
                          'https://intrinseca.com.br/wp-content/uploads/2013/02/capa_A_hospedeira_300dpi_red.jpg',
                      placeholder: (context, url) => Container(
                        width: 160,
                        color: AppColors.lightGrey,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text(
                    'a sadad',
                    style: AppTextStyles.titleLarge,
                  ),
                  RatingStars(
                    starCount: 5,
                    starColor: AppColors.yellow,
                    starSize: 14,
                    valueLabelVisibility: false,
                    value: 2.2,
                  ),
                  Text(
                    ' sadad, asas, estfdesf',
                    style: AppTextStyles.lightGreyRegular,
                  ),
                  Text(
                    '2056 (BR) | 1h36',
                    style: AppTextStyles.regularSmall,
                  ),

                  Text(
                    'a ssrjqwe ikjh lmjw lkwe knmqwkenwkq nkjwnqenk, mkwqjeikqw njkme,wm woeqwe kjpo hjwei obs gtf kjewrmaõsudçjik adad',
                    style: AppTextStyles.regularSmall,
                  ),

                  CastBox(),
                  MovieTrailer(),
                  const SizedBox(height: 30),
                  RationgPanel(vateAverge: 20, voteCount: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
