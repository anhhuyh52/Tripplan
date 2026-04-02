import 'package:flutter/material.dart';
import 'package:vora/theme/tripify_colors.dart';
import 'package:vora/widgets/bottom_nav_bar.dart';
import 'package:vora/widgets/tripify_logo.dart';
import 'travel_planner_screen.dart';
import 'profile_screen.dart';
import 'trip_detail_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = [
      const HomeTab(),
      const SavedTab(),
      const MyTripsTab(),
      const SettingsTab(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          IndexedStack(
            index: _selectedIndex,
            children: _tabs,
          ),
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: BottomNavBar(
              selectedIndex: _selectedIndex,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 🏠 HOME TAB
// ─────────────────────────────────────────────────────────────────────────────

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const TripifyLogo(size: 32, color: TripifyColors.primary),
                const Text(
                  'Tripify',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.notifications_none_rounded),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TravelPlannerScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Text('Search destinations...', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),
          _buildSectionHeader('Popular Destinations'),
          const SizedBox(height: 16),
          SizedBox(
            height: 240,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: const [
                _DestinationCard(
                  name: 'Tokyo, Tokyo',
                  country: 'Japan',
                  flag: '🇯🇵',
                  color: Color(0xFFFFD1DC), // Soft pink
                ),
                SizedBox(width: 16),
                _DestinationCard(
                  name: 'Paris, France',
                  country: 'France',
                  flag: '🇫🇷',
                  color: Color(0xFFFFE5B4), // Peach
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          _buildSectionHeader('Travel Articles'),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Container(
              height: 120,
              decoration: BoxDecoration(
                color: TripifyColors.primaryLight,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(
                child: Text('Curated Travel Guides Coming Soon'),
              ),
            ),
          ),
          const SizedBox(height: 120), // Bottom padding for NavBar
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: TripifyColors.textMain,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('View All', style: TextStyle(color: TripifyColors.primary)),
          ),
        ],
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final String name;
  final String country;
  final String flag;
  final Color color;

  const _DestinationCard({
    required this.name,
    required this.country,
    required this.flag,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Stack(
                children: [
                   const Positioned(
                    top: 10,
                    right: 10,
                    child: CircleAvatar(
                      backgroundColor: Colors.white70,
                      radius: 14,
                      child: Icon(Icons.bookmark_outline, size: 16, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(flag),
                    const SizedBox(width: 4),
                    Text(country, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                    const Spacer(),
                    const Icon(Icons.more_vert, size: 16, color: Colors.grey),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 🔖 SAVED TAB
// ─────────────────────────────────────────────────────────────────────────────

class SavedTab extends StatelessWidget {
  const SavedTab({super.key});

  @override
  Widget build(BuildContext context) {
    bool isEmpty = false; // Toggle for testing empty state

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: const Padding(
          padding: EdgeInsets.only(left: 24.0),
          child: Center(child: TripifyLogo(size: 24, color: TripifyColors.primary)),
        ),
        title: const Text('Saved', style: TextStyle(color: TripifyColors.textMain, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search, color: TripifyColors.textMain), onPressed: () {}),
          const SizedBox(width: 16),
        ],
      ),
      body: isEmpty 
        ? const _EmptyState(
            icon: Icons.bookmark_outline_rounded,
            title: 'Empty',
            subtitle: 'Start building your travel wishlist by saving inspiring destinations and experiences.',
          )
        : ListView(
            padding: const EdgeInsets.all(24),
            children: const [
              _DestinationCardWide(
                name: 'Tokyo, Tokyo',
                country: 'Japan',
                flag: '🇯🇵',
                color: Color(0xFFFFD1DC),
              ),
              SizedBox(height: 24),
              _DestinationCardWide(
                name: 'Prague, Prague',
                country: 'Czech Republic',
                flag: '🇨🇿',
                color: Color(0xFFADD8E6),
              ),
              SizedBox(height: 120),
            ],
          ),
    );
  }
}

class _DestinationCardWide extends StatelessWidget {
  final String name;
  final String country;
  final String flag;
  final Color color;

  const _DestinationCardWide({
    required this.name,
    required this.country,
    required this.flag,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Stack(
            children: [
              Positioned(
                top: 12,
                right: 12,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 18,
                  child: Icon(Icons.bookmark, size: 20, color: Colors.black),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(flag),
                    const SizedBox(width: 4),
                    Text(country, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const Icon(Icons.more_vert, color: Colors.grey),
          ],
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _EmptyState({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 48.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey[50],
              child: Icon(icon, size: 40, color: Colors.black),
            ),
            const SizedBox(height: 32),
            Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, height: 1.5, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 📍 MY TRIPS TAB
// ─────────────────────────────────────────────────────────────────────────────

class MyTripsTab extends StatefulWidget {
  const MyTripsTab({super.key});

  @override
  State<MyTripsTab> createState() => _MyTripsTabState();
}

class _MyTripsTabState extends State<MyTripsTab> {
  bool _isActive = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: const Padding(
          padding: EdgeInsets.only(left: 24.0),
          child: Center(child: TripifyLogo(size: 24, color: TripifyColors.primary)),
        ),
        title: const Text('My Trips', style: TextStyle(color: TripifyColors.textMain, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search, color: TripifyColors.textMain), onPressed: () {}),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          // Toggle
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  _buildToggleItem('Active', _isActive, () => setState(() => _isActive = true)),
                  _buildToggleItem('Passed', !_isActive, () => setState(() => _isActive = false)),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: const [
                _TripCard(
                  name: 'Tokyo, Japan',
                  date: 'Dec 12 - Dec 14, 2023',
                  travelers: 'A Couple',
                  category: 'Luxury',
                  flag: '🇯🇵',
                  color: Color(0xFFFFD1DC),
                ),
                SizedBox(height: 24),
                _TripCard(
                  name: 'Paris, France',
                  date: 'Oct 05 - Oct 10, 2023',
                  travelers: 'Solos',
                  category: 'Standard',
                  flag: '🇫🇷',
                  color: Color(0xFFFFE5B4),
                ),
                SizedBox(height: 120),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleItem(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: active ? TripifyColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: active ? Colors.white : Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  final String name;
  final String date;
  final String travelers;
  final String category;
  final String flag;
  final Color color;

  const _TripCard({
    required this.name,
    required this.date,
    required this.travelers,
    required this.category,
    required this.flag,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TripDetailScreen(
              name: name,
              date: date,
              travelers: travelers,
              category: category,
              flag: flag,
            ),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      Text(flag),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$date • $travelers • $category',
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
              const Icon(Icons.more_vert, color: Colors.grey),
            ],
          ),
        ],
      ),
    );
  }
}


// ─────────────────────────────────────────────────────────────────────────────
// ⚙️ SETTINGS TAB
// ─────────────────────────────────────────────────────────────────────────────

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Settings', style: TextStyle(color: TripifyColors.textMain, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
           ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Profile'),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
            },
          ),
          const ListTile(
            leading: Icon(Icons.notifications_none),
            title: Text('Notifications'),
          ),
          const ListTile(
            leading: Icon(Icons.security),
            title: Text('Security'),
          ),
          const ListTile(
            leading: Icon(Icons.help_outline),
            title: Text('Support'),
          ),
        ],
      ),
    );
  }
}
