import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'create_event_screen.dart';

class HostDashboardScreen extends StatelessWidget {
  const HostDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Host Dashboard'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary cards
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    context,
                    'Upcoming Events',
                    '12',
                    Icons.event,
                    AppColors.softOrange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildSummaryCard(
                    context,
                    'Earnings',
                    '\$2,450',
                    Icons.attach_money,
                    AppColors.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    context,
                    'Ratings',
                    '4.8',
                    Icons.star,
                    AppColors.warning,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildSummaryCard(
                    context,
                    'Total Guests',
                    '156',
                    Icons.people,
                    AppColors.darkGreen,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Create new event button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const CreateEventScreen()),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Create New Event'),
              ),
            ),
            const SizedBox(height: 32),
            // Hosted events list
            Text(
              'My Events',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildEventItem(
              context,
              'Authentic Italian Dinner',
              'Dec 15, 7:00 PM',
              '12/20 seats',
              '\$35/person',
            ),
            _buildEventItem(
              context,
              'Sunday Brunch Gathering',
              'Dec 16, 10:00 AM',
              '8/15 seats',
              '\$25/person',
            ),
            _buildEventItem(
              context,
              'Home-Style Pakistani Lunch',
              'Dec 17, 1:00 PM',
              '20/20 seats',
              '\$20/person',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(
              value,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventItem(
    BuildContext context,
    String title,
    String dateTime,
    String seats,
    String price,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.warmBeige,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.restaurant,
            color: AppColors.softOrange,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(dateTime, style: Theme.of(context).textTheme.bodySmall),
            Text(seats, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        trailing: Text(
          price,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.softOrange,
                fontWeight: FontWeight.bold,
              ),
        ),
        onTap: () {
          // Navigate to event details/edit
        },
      ),
    );
  }
}

