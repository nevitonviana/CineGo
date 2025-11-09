import 'package:flutter/material.dart';

import '../../core/themes/text_styles.dart';

class RationgPanel extends StatelessWidget {
  final double vateAverge;
  final int voteCount;

  const RationgPanel({
    super.key,
    required this.vateAverge,
    required this.voteCount,
    required voteAverage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Avaliação",
          style: AppTextStyles.boldMedium,
        ),
        const SizedBox(height: 8),
        Text(
          vateAverge.toStringAsFixed(2),
          style: AppTextStyles.boldLarge.copyWith(fontSize: 44),
        ),

        Text(
          'Total de $voteCount avaliações',
          style: AppTextStyles.lightGreySmall,
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
