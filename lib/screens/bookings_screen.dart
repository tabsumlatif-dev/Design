import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'event_details_screen.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = [
      {
        'id': '1',
        'title': 'Authentic Italian Dinner',
        'hostName': 'Maria\'s Kitchen',
        'dateTime': 'Dec 15, 7:00 PM',
        'status': 'confirmed',
        'seats': 2,
        'price': 70.0,
        'imageUrl': 'https://via.placeholder.com/400x200',
      },
      {
        'id': '2',
        'title': 'Sunday Brunch Gathering',
        'hostName': 'The Garden Café',
        'dateTime': 'Dec 16, 10:00 AM',
        'status': 'pending',
        'seats': 1,
        'price': 25.0,
        'imageUrl': 'https://via.placeholder.com/400x200',
      },
      {
        'id': '3',
        'title': 'Home-Style Pakistani Lunch',
        'hostName': 'Amina\'s Home',
        'dateTime': 'Dec 17, 1:00 PM',
        'status': 'cancelled',
        'seats': 3,
        'price': 60.0,
        'imageUrl': 'https://via.placeholder.com/400x200',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bookings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: bookings.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.bookmark_border,
                    size: 64,
                    color: AppColors.lightGray,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No bookings yet',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.mediumGray,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Start exploring events to make your first booking',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.mediumGray,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: bookings.length,
              itemBuilder: (context, index) {
                final booking = bookings[index];
                return _buildBookingCard(context, booking);
              },
            ),
    );
  }

  Widget _buildBookingCard(BuildContext context, Map<String, dynamic> booking) {
    Color statusColor;
    String statusText;
    IconData statusIcon;

    switch (booking['status']) {
      case 'confirmed':
        statusColor = AppColors.success;
        statusText = 'Confirmed';
        statusIcon = Icons.check_circle;
        break;
      case 'pending':
        statusColor = AppColors.warning;
        statusText = 'Pending';
        statusIcon = Icons.pending;
        break;
      case 'cancelled':
        statusColor = AppColors.error;
        statusText = 'Cancelled';
        statusIcon = Icons.cancel;
        break;
      default:
        statusColor = AppColors.mediumGray;
        statusText = 'Unknown';
        statusIcon = Icons.help;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => EventDetailsScreen(event: booking),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Event image
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.warmBeige,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    booking['imageUrl'] ?? 'https://via.placeholder.com/80',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.restaurant,
                        size: 40,
                        color: AppColors.softOrange,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Event details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking['title'] ?? 'Event',
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      booking['hostName'] ?? 'Host',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          size: 14,
                          color: AppColors.mediumGray,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          booking['dateTime'] ?? 'TBD',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.chair,
                          size: 14,
                          color: AppColors.mediumGray,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${booking['seats']} ${booking['seats'] == 1 ? 'seat' : 'seats'}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '\$${booking['price']?.toStringAsFixed(0) ?? '0'}',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: AppColors.softOrange,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Status badge
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: statusColor),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(statusIcon, size: 12, color: statusColor),
                        const SizedBox(width: 4),
                        Text(
                          statusText,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

