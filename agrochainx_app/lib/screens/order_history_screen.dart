import 'package:flutter/material.dart';
import 'package:agrochainx_app/screens/shipment_tracking_screen.dart'; // To navigate back to tracking for an order


class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  // Sample order data
  final List<Map<String, dynamic>> _orders = [
    {
      'id': 'AGX-00101',
      'productName': 'Organic Wheat Grains',
      'imageUrl': 'assets/images/wheat.jpg',
      'quantity': 5,
      'unitPrice': 500.00,
      'totalPaid': 2505.00, // Includes shipping
      'orderDate': 'Oct 26, 2023',
      'status': 'Delivered',
      'deliveryDate': 'Oct 28, 2023',
    },
    {
      'id': 'AGX-00102',
      'productName': 'Fresh Red Tomatoes',
      'imageUrl': 'assets/images/tomatoes.jpg',
      'quantity': 10,
      'unitPrice': 15.00,
      'totalPaid': 155.00,
      'orderDate': 'Oct 27, 2023',
      'status': 'Out for Delivery',
      'deliveryDate': null, // Not yet delivered
    },
    {
      'id': 'AGX-00103',
      'productName': 'Used Tractor - Model X',
      'imageUrl': 'assets/images/tractor.jpg',
      'quantity': 1,
      'unitPrice': 15000.00,
      'totalPaid': 15005.00,
      'orderDate': 'Oct 20, 2023',
      'status': 'Completed', // For digital or non-trackable
      'deliveryDate': 'Oct 21, 2023',
    },
    {
      'id': 'AGX-00104',
      'productName': 'Fresh Cow Milk',
      'imageUrl': 'assets/images/milk.jpg',
      'quantity': 20,
      'unitPrice': 2.50,
      'totalPaid': 55.00,
      'orderDate': 'Oct 28, 2023',
      'status': 'Processing',
      'deliveryDate': null,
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
          'My Orders',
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
      body: _orders.isEmpty
          ? const Center(
              child: Text(
                'You have no past orders yet.',
                style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(24.0),
              itemCount: _orders.length,
              itemBuilder: (context, index) {
                final order = _orders[index];
                return _buildOrderCard(context, order);
              },
            ),
    );
  }

  Widget _buildOrderCard(BuildContext context, Map<String, dynamic> order) {
    Color statusColor;
    IconData statusIcon;
    switch (order['status']) {
      case 'Delivered':
        statusColor = Colors.green.shade400;
        statusIcon = Icons.check_circle_outline;
        break;
      case 'Out for Delivery':
        statusColor = Colors.lightBlue.shade400;
        statusIcon = Icons.local_shipping_outlined;
        break;
      case 'Processing':
        statusColor = Colors.orange.shade400;
        statusIcon = Icons.schedule;
        break;
      case 'Shipped':
        statusColor = Colors.blue.shade400;
        statusIcon = Icons.fire_truck;
        break;
      default:
        statusColor = const Color(0xFF8B949E);
        statusIcon = Icons.info_outline;
    }

    return GestureDetector(
      onTap: () {
        // Navigate to a detailed order screen or tracking screen
        if (order['status'] != 'Completed' && order['status'] != 'Delivered') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ShipmentTrackingScreen(
                orderId: order['id'],
                productName: order['productName'],
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Order ${order['id']} details (Functionality to be implemented for delivered/completed orders)!')),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: const Color(0xFF161B22), // Darker card background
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
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    order['imageUrl'],
                    height: 60,
                    width: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 60,
                        width: 60,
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
                        order['productName'],
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Order ID: ${order['id']}',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: Color(0xFF8B949E),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${order['totalPaid'].toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Color(0xFF1FBF75),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${order['quantity']} x \$${order['unitPrice'].toStringAsFixed(2)}',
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
            const Divider(color: Colors.white10, height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(statusIcon, color: statusColor, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      order['status'],
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Ordered: ${order['orderDate']}',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: Color(0xFF8B949E),
                  ),
                ),
              ],
            ),
            if (order['status'] == 'Delivered' && order['deliveryDate'] != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(Icons.calendar_month, color: Color(0xFF8B949E), size: 16),
                    const SizedBox(width: 4),
                    Text(
                      'Delivered: ${order['deliveryDate']}',
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        color: Color(0xFF8B949E),
                      ),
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