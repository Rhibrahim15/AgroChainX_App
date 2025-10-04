import 'package:flutter/material.dart';
// import 'package:agrochainx_app/screens/field_details_screen.dart'; // Will create this next

class FarmManagementScreen extends StatefulWidget {
  const FarmManagementScreen({super.key});

  @override
  State<FarmManagementScreen> createState() => _FarmManagementScreenState();
}

class _FarmManagementScreenState extends State<FarmManagementScreen> {
  // Simulated farm data
  final List<Map<String, dynamic>> _farms = [
    {
      'id': 'farm001',
      'name': 'Green Acres Farm',
      'location': 'Springfield, IL',
      'totalArea': '150 acres',
      'status': 'Active',
      'crops': ['Wheat', 'Corn'],
      'imageUrl': 'assets/images/farm1.jpg', // Placeholder
      'fields': [
        {'id': 'field001', 'name': 'North Field', 'crop': 'Wheat', 'area': '50 acres', 'status': 'Growing'},
        {'id': 'field002', 'name': 'South Field', 'crop': 'Corn', 'area': '100 acres', 'status': 'Harvest Ready'},
      ],
    },
    {
      'id': 'farm002',
      'name': 'Sunrise Orchards',
      'location': 'Sunny Valley, CA',
      'totalArea': '80 acres',
      'status': 'Active',
      'crops': ['Apples', 'Pears'],
      'imageUrl': 'assets/images/farm2.jpg', // Placeholder
      'fields': [
        {'id': 'field003', 'name': 'Apple Orchard', 'crop': 'Apples', 'area': '60 acres', 'status': 'Harvesting'},
        {'id': 'field004', 'name': 'Pear Grove', 'crop': 'Pears', 'area': '20 acres', 'status': 'Dormant'},
      ],
    },
    {
      'id': 'farm003',
      'name': 'Riverside Dairy',
      'location': 'Lakeside, WI',
      'totalArea': '200 acres',
      'status': 'Inactive', // Example of an inactive farm
      'crops': ['Pasture', 'Alfalfa'], // For dairy, focus on feed crops
      'imageUrl': 'assets/images/farm3.jpg', // Placeholder
      'fields': [
        {'id': 'field005', 'name': 'Pasture 1', 'crop': 'Pasture', 'area': '120 acres', 'status': 'Grazing'},
        {'id': 'field006', 'name': 'Alfalfa Field', 'crop': 'Alfalfa', 'area': '80 acres', 'status': 'Regrowing'},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Farm Management',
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
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add New Farm functionality (to be implemented)')),
              );
            },
          ),
        ],
      ),
      body: _farms.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.agriculture_outlined, color: Color(0xFF8B949E), size: 60),
                  const SizedBox(height: 16),
                  Text(
                    'No Farms Registered Yet',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontFamily: 'Poppins',
                          color: const Color(0xFF8B949E),
                        ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Add your farm to get started with management and insights.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: Color(0xFF8B949E),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Add New Farm functionality')),
                      );
                    },
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text('Add Your First Farm', style: TextStyle(fontFamily: 'Inter', color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1FBF75),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _farms.length,
              itemBuilder: (context, index) {
                final farm = _farms[index];
                return _buildFarmCard(context, farm);
              },
            ),
    );
  }

  Widget _buildFarmCard(BuildContext context, Map<String, dynamic> farm) {
    final List<String> crops = List<String>.from(farm['crops']);
    final String cropList = crops.join(', ');
    final bool isActive = farm['status'] == 'Active';

    return GestureDetector(
      onTap: () {
        // Navigate to a detailed screen for this specific farm
        // For now, let's use a placeholder, but this would go to FieldDetailsScreen or a dedicated FarmDetailScreen
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Viewing details for ${farm['name']} (Farm details screen to be implemented)')),
        );
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => FieldDetailsScreen(farm: farm)),
        // );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                farm['imageUrl'],
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 180,
                    color: Colors.white10,
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image, color: Colors.white54, size: 80),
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
                    farm['name'],
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, color: const Color(0xFF8B949E), size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          farm['location'],
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            color: Color(0xFF8B949E),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.straighten, color: const Color(0xFF8B949E), size: 18),
                      const SizedBox(width: 8),
                      Text(
                        farm['totalArea'],
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          color: Color(0xFF8B949E),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.grass_outlined, color: const Color(0xFF8B949E), size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          cropList,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            color: Color(0xFF8B949E),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: isActive ? Colors.green.shade600.withOpacity(0.2) : Colors.grey.shade660.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          farm['status'],
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isActive ? Colors.green.shade400 : Colors.grey.shade400,
                          ),
                        ),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () {
                          // This would navigate to a detailed view of fields within this farm
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Viewing fields for ${farm['name']} (sub-screen to be implemented)')),
                          );
                        },
                        icon: const Icon(Icons.arrow_forward, color: Color(0xFF1FBF75), size: 18),
                        label: Text(
                          'View ${farm['fields'].length} Fields',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            color: Color(0xFF1FBF75),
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
      ),
    );
  }
}