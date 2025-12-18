import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final double starSize;
  final Color? color;
  final bool showRatingNumber;

  const RatingStars({
    super.key,
    required this.rating,
    this.starSize = 16,
    this.color,
    this.showRatingNumber = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          if (index < rating.floor()) {
            return Icon(
              Icons.star,
              size: starSize,
              color: color ?? AppColors.warning,
            );
          } else if (index < rating) {
            return Icon(
              Icons.star_half,
              size: starSize,
              color: color ?? AppColors.warning,
            );
          } else {
            return Icon(
              Icons.star_border,
              size: starSize,
              color: color ?? AppColors.lightGray,
            );
          }
        }),
        if (showRatingNumber) ...[
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: starSize * 0.9,
              color: AppColors.mediumGray,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }
}

