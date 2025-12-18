import 'package:flutter/material.dart';
import '../widgets/event_card.dart';
import '../widgets/custom_chip.dart';
import 'event_details_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'Breakfast', 'Lunch', 'Dinner', 'Snacks', 'Dessert'];
    String selectedCategory = 'All';

    final events = [
      {
        'id': '1',
        'title': 'Authentic Italian Dinner',
        'hostName': 'Maria\'s Kitchen',
        'mealType': 'Dinner',
        'dateTime': 'Dec 15, 7:00 PM',
        'price': 35.0,
        'rating': 4.8,
        'imageUrl': 'https://via.placeholder.com/400x200',
      },
      {
        'id': '2',
        'title': 'Sunday Brunch Gathering',
        'hostName': 'The Garden Café',
        'mealType': 'Breakfast',
        'dateTime': 'Dec 16, 10:00 AM',
        'price': 25.0,
        'rating': 4.6,
        'imageUrl': 'https://via.placeholder.com/400x200',
      },
      {
        'id': '3',
        'title': 'Home-Style Pakistani Lunch',
        'hostName': 'Amina\'s Home',
        'mealType': 'Lunch',
        'dateTime': 'Dec 17, 1:00 PM',
        'price': 20.0,
        'rating': 4.9,
        'imageUrl': 'https://via.placeholder.com/400x200',
      },
      {
        'id': '4',
        'title': 'French Pastry Workshop',
        'hostName': 'Le Patisserie',
        'mealType': 'Dessert',
        'dateTime': 'Dec 18, 3:00 PM',
        'price': 45.0,
        'rating': 4.7,
        'imageUrl': 'https://via.placeholder.com/400x200',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Category chips
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: CustomChip(
                    label: category,
                    isSelected: selectedCategory == category,
                    onTap: () {
                      // Update selected category
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          // Events grid/list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                return EventCard(
                  imageUrl: event['imageUrl'] as String? ?? '',
                  title: event['title'] as String? ?? '',
                  hostName: event['hostName'] as String? ?? '',
                  mealType: event['mealType'] as String? ?? '',
                  dateTime: event['dateTime'] as String? ?? '',
                  price: (event['price'] as num?)?.toDouble() ?? 0.0,
                  rating: (event['rating'] as num?)?.toDouble() ?? 0.0,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => EventDetailsScreen(event: event),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

