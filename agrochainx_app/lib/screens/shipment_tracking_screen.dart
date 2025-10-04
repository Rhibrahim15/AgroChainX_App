import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';

class ShipmentTrackingScreen extends StatefulWidget {
  final String orderId;
  final String productName;

  const ShipmentTrackingScreen({
    super.key,
    required this.orderId,
    required this.productName,
  });

  @override
  State<ShipmentTrackingScreen> createState() => _ShipmentTrackingScreenState();
}

class _ShipmentTrackingScreenState extends State<ShipmentTrackingScreen> {
  // Placeholder tracking data
  final List<Map<String, String>> _trackingHistory = [
    {'status': 'Order Placed', 'date': 'Oct 26, 10:00 AM', 'location': ''},
    {'status': 'Shipped', 'date': 'Oct 26, 03:00 PM', 'location': 'Seller Warehouse, Region A'},
    {'status': 'In Transit', 'date': 'Oct 27, 09:00 AM', 'location': 'Sorting Facility, City X'},
    {'status': 'Out for Delivery', 'date': 'Oct 28, 08:30 AM', 'location': 'Local Hub, Your City'},
    // {'status': 'Delivered', 'date': 'Oct 28, 02:00 PM', 'location': 'Recipient Address'},
  ];

  @override
  Widget build(BuildContext context) {
    final currentStatus = _trackingHistory.last['status'];
    final bool isDelivered = currentStatus == 'Delivered';

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Track Shipment',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Order Details',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF161B22),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Column(
                children: [
                  _buildInfoRow('Order ID:', widget.orderId),
                  const SizedBox(height: 8),
                  _buildInfoRow('Product:', widget.productName),
                  const SizedBox(height: 8),
                  _buildInfoRow('Current Status:', currentStatus),
                ],
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              'Tracking History',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            // Timeline-like tracking history
            Column(
              children: _trackingHistory.map((event) {
                final bool isLast = event == _trackingHistory.last;
                return _buildTrackingStep(
                  event['status']!,
                  event['date']!,
                  event['location']!,
                  isLast,
                  isDelivered,
                );
              }).toList(),
            ),
            const SizedBox(height: 40),

            PrimaryButton(
              title: isDelivered ? 'View Order Details' : 'Contact Support',
              onPressed: () {
                if (isDelivered) {
                  print('View full order details tapped');
                } else {
                  print('Contact support for order ${widget.orderId}');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Contact support functionality to be implemented!')),
                  );
                }
              },
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst); // Go back to the very first screen (Dashboard)
              },
              child: const Text(
                'Back to Dashboard',
                style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 16),
        ),
        Text(
          value,
          style: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildTrackingStep(String status, String date, String location, bool isCurrent, bool isDelivered) {
    Color activeColor = const Color(0xFF1FBF75);
    Color inactiveColor = const Color(0xFF8B949E).withOpacity(0.5);
    Color textColor = isCurrent && !isDelivered ? activeColor : Colors.white;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              Icons.check_circle,
              color: isCurrent ? activeColor : inactiveColor,
              size: 24,
            ),
            if (!isDelivered || !isCurrent) // Don't draw line after last step if delivered
              Container(
                width: 2,
                height: 60, // Height of the line between steps
                color: isCurrent ? activeColor : inactiveColor,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                status,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: textColor,
                ),
              ),
              if (location.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  location,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: Color(0xFF8B949E),
                  ),
                ),
              ],
              const SizedBox(height: 16), // Space after this step's content
            ],
          ),
        ),
      ],
    );
  }
}