import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/rating_stars.dart';
import 'booking_confirmation_screen.dart';

class EventDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Image carousel
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.warmBeige,
                child: Image.network(
                  event['imageUrl'] ?? 'https://via.placeholder.com/400x300',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.restaurant,
                        size: 100,
                        color: AppColors.softOrange,
                      ),
                    );
                  },
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Event title
                  Text(
                    event['title'] ?? 'Event Title',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  const SizedBox(height: 16),
                  // Host profile snippet
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.warmBeige,
                        child: Icon(
                          Icons.person,
                          color: AppColors.softOrange,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event['hostName'] ?? 'Host Name',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            RatingStars(
                              rating: event['rating'] ?? 4.5,
                              starSize: 14,
                              showRatingNumber: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Date, time, location
                  _buildInfoRow(
                    context,
                    Icons.calendar_today,
                    'Date & Time',
                    event['dateTime'] ?? 'TBD',
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    context,
                    Icons.location_on,
                    'Location',
                    '123 Main St, New York, NY',
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    context,
                    Icons.attach_money,
                    'Price',
                    '\$${event['price']?.toStringAsFixed(0) ?? '0'}/person',
                  ),
                  const SizedBox(height: 32),
                  // Menu details
                  Text(
                    'Menu',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.warmBeige,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      '• Pasta Carbonara\n• Caesar Salad\n• Garlic Bread\n• Tiramisu\n• Wine Selection',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // About the gathering
                  Text(
                    'About the Gathering',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Join us for an authentic Italian dining experience in a cozy home setting. Meet new people, share stories, and enjoy delicious home-cooked meals.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 32),
                  // Ratings and reviews
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Reviews',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      TextButton(
                        onPressed: () {
                          // Navigate to reviews screen
                        },
                        child: const Text('See All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildReviewItem(
                    context,
                    'John Doe',
                    'Amazing experience! Great food and wonderful company.',
                    5.0,
                  ),
                  _buildReviewItem(
                    context,
                    'Jane Smith',
                    'Highly recommend! The host was very welcoming.',
                    4.5,
                  ),
                  const SizedBox(height: 100), // Space for sticky button
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BookingConfirmationScreen(event: event),
                  ),
                );
              },
              child: const Text('Book Seat'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      children: [
        Icon(icon, color: AppColors.softOrange, size: 20),
        const SizedBox(width: 12),
        Text(
          '$label: ',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildReviewItem(
    BuildContext context,
    String name,
    String review,
    double rating,
  ) {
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
              const CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.warmBeige,
                child: Icon(Icons.person, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              RatingStars(rating: rating, starSize: 14),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            review,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

