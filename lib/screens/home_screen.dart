import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/event_card.dart';
import '../widgets/custom_chip.dart';
import 'event_details_screen.dart';
import 'notifications_screen.dart';
import 'bookings_screen.dart';
import 'profile_screen.dart';
import 'explore_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const _HomeContent(),
    const ExploreScreen(),
    const BookingsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatefulWidget {
  const _HomeContent();

  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  final String _selectedLocation = 'New York, NY';
  String _selectedFilter = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _filters = ['All', 'Breakfast', 'Lunch', 'Dinner', 'Price', 'Distance'];

  final List<Map<String, dynamic>> _events = [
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
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.location_on, color: AppColors.softOrange),
            const SizedBox(width: 8),
            TextButton(
              onPressed: () {
                // Show location picker
              },
              child: Text(
                _selectedLocation,
                style: const TextStyle(
                  color: AppColors.darkGray,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              );
            },
          ),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search events...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Filter chips
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: CustomChip(
                    label: filter,
                    isSelected: _selectedFilter == filter,
                    onTap: () {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          // Event cards
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _events.length,
              itemBuilder: (context, index) {
                final event = _events[index];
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

