import 'package:flutter/material.dart';
import 'package:agrochainx_app/screens/notification_screen.dart'; // Import the new NotificationScreen
import 'package:agrochainx_app/screens/market_data_screen.dart'; // Import the new MarketDataScreen


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Dummy data for featured products, services, and news
  final List<Map<String, String>> _featuredProducts = [
    {
      'title': 'Organic Wheat Grains',
      'subtitle': 'High-quality, local produce',
      'imageUrl': 'assets/images/wheat.jpg',
      'route': '/marketplace', // Example route
    },
    {
      'title': 'Smart Irrigation System',
      'subtitle': 'Boost your farm efficiency',
      'imageUrl': 'assets/images/irrigation.jpg',
      'route': '/marketplace',
    },
    {
      'title': 'Farm Loan Application',
      'subtitle': 'Access flexible financing',
      'imageUrl': 'assets/images/loan.jpg',
      'route': '/wallet', // Example route
    },
  ];

// Update _featuredProducts to include an entry for Market Data
final List<Map<String, String>> _featuredProducts = [
  {
    'title': 'Organic Wheat Grains',
    'subtitle': 'High-quality, local produce',
    'imageUrl': 'assets/images/wheat.jpg',
    'route': '/marketplace', // Example route
  },
  {
    'title': 'Smart Irrigation System',
    'subtitle': 'Boost your farm efficiency',
    'imageUrl': 'assets/images/irrigation.jpg',
    'route': '/marketplace',
  },
  {
    'title': 'Farm Loan Application',
    'subtitle': 'Access flexible financing',
    'imageUrl': 'assets/images/loan.jpg',
    'route': '/wallet', // Example route
  },
  {
    'title': 'Market Data & Trends', // New entry
    'subtitle': 'Real-time commodity prices',
    'imageUrl': 'assets/images/market_data.jpg', // You'll need this image
    'route': '/market_data', // Custom route for this
  },
];

  final List<Map<String, String>> _newsArticles = [
    {
      'title': 'AgrochainX secures \$5M funding for expansion',
      'source': 'TechCrunch',
      'date': 'Oct 25, 2023',
      'imageUrl': 'assets/images/news1.jpg',
    },
    {
      'title': 'Blockchain revolutionizes supply chain for farmers',
      'source': 'AgriDaily',
      'date': 'Oct 24, 2023',
      'imageUrl': 'assets/images/news2.jpg',
    },
    {
      'title': 'New subsidy programs for sustainable farming',
      'source': 'Gov. News',
      'date': 'Oct 23, 2023',
      'imageUrl': 'assets/images/news3.jpg',
    },
  ];

  // Placeholder for unread notification count
  int _unreadNotificationsCount = 3; // This would typically come from a state management solution or API

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/images/avatar.png'), // Placeholder for user avatar
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome Back,',
                  style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
                ),
                Text(
                  'John Doe', // Replace with dynamic user name
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.white),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NotificationScreen()),
                  );
                  // When returning from NotificationScreen, you might want to refresh count
                  setState(() {
                    _unreadNotificationsCount = 0; // Simulate all read for now
                  });
                },
              ),
              if (_unreadNotificationsCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 14,
                      minHeight: 14,
                    ),
                    child: Text(
                      '$_unreadNotificationsCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () {
              print('Settings tapped');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings screen functionality to be implemented!')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Quick Actions/Balance Overview (Placeholder) ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1FBF75), Color(0xFF168F55)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your AGROX Balance',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '5678.90 AGROX',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      fontSize: 32,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Approx. \$12,500.50 USD',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildQuickActionButton(Icons.arrow_upward, 'Send', () => Navigator.pushNamed(context, '/wallet')),
                      _buildQuickActionButton(Icons.arrow_downward, 'Receive', () => Navigator.pushNamed(context, '/wallet')),
                      _buildQuickActionButton(Icons.swap_horiz, 'Swap', () => Navigator.pushNamed(context, '/wallet')),
                      _buildQuickActionButton(Icons.add_circle_outline, 'Fund', () => Navigator.pushNamed(context, '/wallet')),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // --- Featured Products/Services ---
             // --- Featured Products/Services ---
            Text(
              'Explore & Grow',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180, // Fixed height for horizontal scroll
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _featuredProducts.length,
                itemBuilder: (context, index) {
                  final item = _featuredProducts[index];
                  return _buildFeatureCard(
                    item['title']!,
                    item['subtitle']!,
                    item['imageUrl']!,
                    () {
                      // Custom navigation based on route or specific screen
                      if (item['route'] == '/market_data') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MarketDataScreen()),
                        );
                      } else {
                        // Handle other existing routes (e.g., to Marketplace or Wallet)
                        Navigator.pushNamed(context, item['route']!);
                      }
                    },
                  );
                },
              ),
            ),

            // --- Latest News ---
            Text(
              'Latest News',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _newsArticles.length,
              itemBuilder: (context, index) {
                final article = _newsArticles[index];
                return _buildNewsCard(
                  article['title']!,
                  article['source']!,
                  article['date']!,
                  article['imageUrl']!,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton(IconData icon, String label, VoidCallback onPressed) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            color: Colors.white,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureCard(String title, String subtitle, String imageUrl, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: AssetImage(imageUrl),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  color: Color(0xFF8B949E),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNewsCard(String title, String source, String date, String imageUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imageUrl,
              height: 70,
              width: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 70,
                  width: 70,
                  color: Colors.grey.shade700,
                  child: const Icon(Icons.broken_image, color: Colors.white70),
                );
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      source,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        color: Color(0xFF8B949E),
                      ),
                    ),
                    const Text(
                      ' • ',
                      style: TextStyle(color: Color(0xFF8B949E)),
                    ),
                    Text(
                      date,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        color: Color(0xFF8B949E),
                      ),
                    ),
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