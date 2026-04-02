import 'package:flutter/material.dart';
import 'package:vora/theme/tripify_colors.dart';

class TripDetailScreen extends StatelessWidget {
  final String name;
  final String date;
  final String travelers;
  final String category;
  final String flag;

  const TripDetailScreen({
    super.key,
    required this.name,
    required this.date,
    required this.travelers,
    required this.category,
    required this.flag,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // 🖼️ Header Image with Actions
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: TripifyColors.primary,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.8),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              _buildCircleButton(Icons.share_outlined),
              _buildCircleButton(Icons.more_vert),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: const Color(0xFFFFD1DC), // Tokyo Mockup Color
                child: const Center(
                  child: Icon(Icons.image, size: 100, color: Colors.white54),
                ),
              ),
            ),
          ),
          // 📝 Trip Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '$name $flag',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$date • $travelers • $category',
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 24),
                  // 🗺️ Map Preview
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.map_outlined,
                        size: 40,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // 📅 Date Tabs
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildDateTab('December 12th', true),
                        const SizedBox(width: 12),
                        _buildDateTab('December 13th', false),
                        const SizedBox(width: 12),
                        _buildDateTab('December 14th', false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // 🏁 ITINERARY LIST
                  _buildItineraryItem(
                    icon: Icons.local_cafe_outlined,
                    title: "Cafe de L'Ambre",
                    rating: 4.5,
                    reviews: 1210,
                    time: '12:00 PM - 02:00 PM',
                    price: '¥11.00',
                    color: Colors.orange[100]!,
                  ),
                  _buildItineraryItem(
                    icon: Icons.camera_alt_outlined,
                    title: "Tokyo Tower",
                    rating: 4.8,
                    reviews: 42100,
                    time: '03:00 PM - 05:00 PM',
                    price: '¥25.00',
                    color: Colors.red[100]!,
                  ),
                  _buildItineraryItem(
                    icon: Icons.restaurant_outlined,
                    title: "Tsukiji Tama Sushi",
                    rating: 4.6,
                    reviews: 2790,
                    time: '07:00 PM - 09:00 PM',
                    price: '¥35.00',
                    color: Colors.blue[100]!,
                  ),
                  _buildItineraryItem(
                    icon: Icons.account_balance_outlined,
                    title: "Imperial Palace",
                    rating: 4.3,
                    reviews: 18900,
                    time: '09:00 AM - 11:00 AM',
                    price: 'Free',
                    color: Colors.green[100]!,
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: TripifyColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildCircleButton(IconData icon) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: CircleAvatar(
        backgroundColor: Colors.white.withOpacity(0.8),
        child: Icon(icon, color: Colors.black, size: 20),
      ),
    );
  }

  Widget _buildDateTab(String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: active ? TripifyColors.primary : Colors.grey[100],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.white : Colors.grey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildItineraryItem({
    required IconData icon,
    required String title,
    required double rating,
    required int reviews,
    required String time,
    required String price,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 24, color: Colors.black87),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '$rating',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '($reviews reviews)',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          time,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.currency_yen,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          price,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.location_on_outlined, size: 16),
            label: const Text(
              'View on Google Maps',
              style: TextStyle(fontSize: 13),
            ),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              foregroundColor: TripifyColors.primary,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(),
        ],
      ),
    );
  }
}
