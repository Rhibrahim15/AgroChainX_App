import 'package:flutter/material.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _userPoints = 1250; // Simulated user points

  final List<Map<String, dynamic>> _availableRewards = [
    {
      'title': '10% Off Marketplace Voucher',
      'pointsCost': 500,
      'description': 'Save on your next purchase of any agricultural product.',
      'imageUrl': 'assets/images/voucher.png',
    },
    {
      'title': 'Free Agrobot Premium Access (1 Month)',
      'pointsCost': 1000,
      'description': 'Unlock advanced AI insights and premium Agrobot features.',
      'imageUrl': 'assets/images/agrobot_premium.png',
    },
    {
      'title': '\$5 AGROX Token Reward',
      'pointsCost': 750,
      'description': 'Receive \$5 worth of AGROX tokens directly to your wallet.',
      'imageUrl': 'assets/images/agrox_token.png',
    },
    {
      'title': 'Priority Customer Support',
      'pointsCost': 1500,
      'description': 'Get expedited assistance for all your queries.',
      'imageUrl': 'assets/images/priority_support.png',
    },
  ];

  final List<Map<String, dynamic>> _waysToEarn = [
    {
      'title': 'List a Product on Marketplace',
      'points': '+100 points',
      'description': 'Earn points for every new product listed.',
      'icon': Icons.store_outlined,
      'actionRoute': '/marketplace', // Placeholder route
    },
    {
      'title': 'Complete a Transaction',
      'points': '+50 points',
      'description': 'Earn points for buying or selling successfully.',
      'icon': Icons.receipt_long,
      'actionRoute': '/wallet', // Placeholder route
    },
    {
      'title': 'Refer a Friend',
      'points': '+200 points',
      'description': 'Get points when your friend signs up and makes their first transaction.',
      'icon': Icons.people_outline,
      'actionRoute': '/profile', // Placeholder route, or dedicated referral screen
    },
    {
      'title': 'Achieve AI Insight Milestone',
      'points': '+150 points',
      'description': 'Utilize AI tools to optimize your farm and earn bonuses.',
      'icon': Icons.auto_awesome_outlined,
      'actionRoute': '/explore', // Placeholder route
    },
  ];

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

  void _redeemReward(int pointsCost) {
    if (_userPoints >= pointsCost) {
      setState(() {
        _userPoints -= pointsCost;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reward redeemed! Remaining points: $_userPoints'),
          backgroundColor: const Color(0xFF1FBF75),
        ),
      );
      // In a real app, trigger backend reward fulfillment
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Not enough points! You need ${pointsCost - _userPoints} more.'),
          backgroundColor: Colors.red.shade400,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'AgrochainX Rewards',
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
          labelColor: Colors.white,
          unselectedLabelColor: const Color(0xFF8B949E),
          labelStyle: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontFamily: 'Inter'),
          tabs: const [
            Tab(text: 'Rewards'),
            Tab(text: 'Earn Points'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Rewards Tab
          SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPointsDisplay(),
                const SizedBox(height: 24),
                Text(
                  'Available Rewards',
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
                  itemCount: _availableRewards.length,
                  itemBuilder: (context, index) {
                    final reward = _availableRewards[index];
                    return _buildRewardCard(reward);
                  },
                ),
              ],
            ),
          ),
          // Earn Points Tab
          SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPointsDisplay(),
                const SizedBox(height: 24),
                Text(
                  'Ways to Earn Points',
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
                  itemCount: _waysToEarn.length,
                  itemBuilder: (context, index) {
                    final earnMethod = _waysToEarn[index];
                    return _buildEarnPointsCard(earnMethod);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPointsDisplay() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF1FBF75), const Color(0xFF1FBF75).withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1FBF75).withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.stars, color: Colors.white, size: 40),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Points',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'Poppins',
                      color: Colors.white,
                    ),
              ),
              Text(
                '$_userPoints Points',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRewardCard(Map<String, dynamic> reward) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              reward['imageUrl'],
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 120,
                  color: Colors.white10,
                  alignment: Alignment.center,
                  child: const Icon(Icons.broken_image, color: Colors.white54, size: 50),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reward['title'],
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  reward['description'],
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: Color(0xFF8B949E),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          '${reward['pointsCost']} Points',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.amber,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () => _redeemReward(reward['pointsCost']),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1FBF75),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Redeem',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 15,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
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

  Widget _buildEarnPointsCard(Map<String, dynamic> earnMethod) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Icon(earnMethod['icon'], color: const Color(0xFF1FBF75), size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  earnMethod['title'],
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 17,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  earnMethod['description'],
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: Color(0xFF8B949E),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            earnMethod['points'],
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.amber,
            ),
          ),
        ],
      ),
    );
  }
}