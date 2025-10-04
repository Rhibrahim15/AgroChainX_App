import 'package:flutter/material.dart';

class P2PTradingScreen extends StatefulWidget {
  const P2PTradingScreen({super.key});

  @override
  State<P2PTradingScreen> createState() => _P2PTradingScreenState();
}

class _P2PTradingScreenState extends State<P2PTradingScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'P2P Trading',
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
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF1FBF75),
          labelColor: const Color(0xFF1FBF75),
          unselectedLabelColor: const Color(0xFF8B949E),
          labelStyle: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: 'Buy AGROX'),
            Tab(text: 'Sell AGROX'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Buy AGROX Tab
          ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: 5, // Placeholder number of listings
            itemBuilder: (context, index) {
              return _buildP2PListingCard(
                type: 'Buy',
                username: 'User A${index + 1}',
                rate: 2.2 + (index * 0.05),
                amount: 100 + (index * 10),
                paymentMethod: index.isEven ? 'Bank Transfer' : 'Mobile Money',
              );
            },
          ),
          // Sell AGROX Tab
          ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: 5, // Placeholder number of listings
            itemBuilder: (context, index) {
              return _buildP2PListingCard(
                type: 'Sell',
                username: 'User B${index + 1}',
                rate: 2.1 - (index * 0.03),
                amount: 50 + (index * 5),
                paymentMethod: index.isEven ? 'Mobile Money' : 'Bank Transfer',
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildP2PListingCard({
    required String type,
    required String username,
    required double rate,
    required double amount,
    required String paymentMethod,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                username,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: type == 'Buy' ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  type == 'Buy' ? 'BUY' : 'SELL',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: type == 'Buy' ? Colors.green.shade400 : Colors.red.shade400,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.currency_bitcoin, color: Color(0xFF8B949E), size: 16),
              const SizedBox(width: 8),
              Text(
                'Rate: 1 AGROX = \$${rate.toStringAsFixed(2)} USDT',
                style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.compare_arrows, color: Color(0xFF8B949E), size: 16),
              const SizedBox(width: 8),
              Text(
                'Amount: ${amount.toStringAsFixed(2)} AGROX',
                style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.payment, color: Color(0xFF8B949E), size: 16),
              const SizedBox(width: 8),
              Text(
                'Payment: $paymentMethod',
                style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {
                print('${type}ing AGROX from $username');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Interacting with listing by $username')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: type == 'Buy' ? const Color(0xFF1FBF75) : Colors.red.shade700,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(
                type == 'Buy' ? 'Buy Now' : 'Sell Now',
                style: const TextStyle(fontFamily: 'Inter', color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}