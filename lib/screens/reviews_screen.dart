import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/rating_stars.dart';

class ReviewsScreen extends StatelessWidget {
  final double averageRating;
  final List<Review> reviews;

  const ReviewsScreen({
    super.key,
    this.averageRating = 4.7,
    this.reviews = const [],
  });

  @override
  Widget build(BuildContext context) {
    final mockReviews = reviews.isEmpty
        ? [
            Review(
              reviewerName: 'John Doe',
              rating: 5.0,
              review: 'Amazing experience! Great food and wonderful company. The host was very welcoming and the atmosphere was perfect.',
              date: DateTime.now().subtract(const Duration(days: 2)),
            ),
            Review(
              reviewerName: 'Jane Smith',
              rating: 4.5,
              review: 'Highly recommend! The food was delicious and I met some great people. Will definitely come again.',
              date: DateTime.now().subtract(const Duration(days: 5)),
            ),
            Review(
              reviewerName: 'Mike Johnson',
              rating: 5.0,
              review: 'Best dining experience I\'ve had in a while. Home-cooked meals are unbeatable!',
              date: DateTime.now().subtract(const Duration(days: 7)),
            ),
            Review(
              reviewerName: 'Sarah Williams',
              rating: 4.0,
              review: 'Nice place and good food. The host was friendly and accommodating.',
              date: DateTime.now().subtract(const Duration(days: 10)),
            ),
          ]
        : reviews;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reviews & Ratings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Average rating summary
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      averageRating.toStringAsFixed(1),
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: AppColors.softOrange,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    RatingStars(
                      rating: averageRating,
                      starSize: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Based on ${mockReviews.length} reviews',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Reviews list
            Text(
              'All Reviews',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ...mockReviews.map((review) => _buildReviewItem(context, review)),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewItem(BuildContext context, Review review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.lightGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.warmBeige,
                child: Text(
                  review.reviewerName[0].toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.softOrange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.reviewerName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      _formatDate(review.date),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              RatingStars(rating: review.rating, starSize: 16),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            review.review,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

class Review {
  final String reviewerName;
  final double rating;
  final String review;
  final DateTime date;

  Review({
    required this.reviewerName,
    required this.rating,
    required this.review,
    required this.date,
  });
}

