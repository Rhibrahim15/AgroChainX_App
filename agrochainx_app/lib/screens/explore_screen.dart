import 'package:flutter/material.dart';
import 'package:agrochainx_app/screens/marketplace_screen.dart'; // Import existing
import 'package:agrochainx_app/screens/market_data_screen.dart'; // Import existing
import 'package:agrochainx_app/screens/farm_management_screen.dart'; // Import the new screen

// Placeholder for a future AI Insights screen
class AIInsightsScreen extends StatelessWidget {
  const AIInsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'AI Insights',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_awesome, color: Color(0xFF1FBF75), size: 80),
            const SizedBox(height: 24),
            Text(
              'Unleash the Power of AI for Your Farm',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0),
              child: Text(
                'Get predictive analytics for crop yield, disease detection (via image upload), optimal planting schedules, and resource management.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16,
                  color: Color(0xFF8B949E),
                ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('AI Image Analysis functionality to be implemented!')),
                );
              },
              icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
              label: const Text('Analyze Crop Health', style: TextStyle(fontFamily: 'Inter', color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1FBF75),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
             // Start of Farm Operations Section (NEW)
            const Text(
              'Your Farm Operations',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            _buildExploreCard(
              context,
              title: 'Farm Management',
              subtitle: 'Manage your farms, fields & crops',
              icon: Icons.agriculture_outlined,
              color: Colors.green.shade600, // A distinct green for farm management
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FarmManagementScreen()),
                );
              },
            ),
            // You might want to add other farm-related cards here later, e.g., 'Task Scheduler', 'Equipment Inventory'
            const SizedBox(height: 32),
            // End of Farm Operations Section

            const Text(
              'AI Powered Tools', // Existing section
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            // ... existing AI Insights card ...
            _buildExploreCard(
              context,
              title: 'AI Insights',
              subtitle: 'Predictive analytics & crop health',
              icon: Icons.auto_awesome,
              color: Colors.purple.shade400,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AIInsightsScreen()),
                );
              },
            ),
            const SizedBox(height: 32),

          ],
        ),
      ),
    );
  }
}


class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Explore AgrochainX',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI Powered Tools',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            _buildExploreCard(
              context,
              title: 'AI Insights',
              subtitle: 'Predictive analytics & crop health',
              icon: Icons.auto_awesome,
              color: Colors.purple.shade400,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AIInsightsScreen()),
                );
              },
            ),
            const SizedBox(height: 32),

            const Text(
              'Market & Commerce',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            _buildExploreCard(
              context,
              title: 'Marketplace',
              subtitle: 'Buy and sell agricultural products',
              icon: Icons.store_outlined,
              color: Colors.blue.shade400,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MarketplaceScreen()),
                );
              },
            ),
            _buildExploreCard(
              context,
              title: 'Market Data & Analytics',
              subtitle: 'Real-time commodity prices and trends',
              icon: Icons.analytics_outlined,
              color: const Color(0xFF1FBF75),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MarketDataScreen()),
                );
              },
            ),
            const SizedBox(height: 32),

            const Text(
              'Learning & Resources',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            _buildExploreCard(
              context,
              title: 'Farming Best Practices',
              subtitle: 'Guides, tips, and tutorials for farmers',
              icon: Icons.book_outlined,
              color: Colors.orange.shade400,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Farming Best Practices content coming soon!')),
                );
              },
            ),
            _buildExploreCard(
              context,
              title: 'Blockchain in Agriculture',
              subtitle: 'Learn about transparent supply chains',
              icon: Icons.link_outlined,
              color: Colors.indigo.shade400,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Blockchain education content coming soon!')),
                );
              },
            ),
             _buildExploreCard(
              context,
              title: 'Web3 & Crypto Basics',
              subtitle: 'Understand digital assets & decentralized tech',
              icon: Icons.currency_bitcoin,
              color: Colors.teal.shade400,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Web3 & Crypto basics content coming soon!')),
                );
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildExploreCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Color color,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 28),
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
                      fontWeight: FontWeight.w500,
                      fontSize: 17,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13,
                      color: Color(0xFF8B949E),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Color(0xFF8B949E), size: 16),
          ],
        ),
      ),
    );
  }
}