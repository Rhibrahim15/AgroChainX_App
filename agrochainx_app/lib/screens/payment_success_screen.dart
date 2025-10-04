import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';
import 'package:agrochainx_app/screens/shipment_tracking_screen.dart'; // Import ShipmentTrackingScreen


class PaymentSuccessScreen extends StatelessWidget {
  final String productName;
  final double totalPrice;
  final String orderId;

  const PaymentSuccessScreen({
    super.key,
    required this.productName,
    required this.totalPrice,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle_outline,
                color: Color(0xFF1FBF75),
                size: 100,
              ),
              const SizedBox(height: 32),
              const Text(
                'Payment Successful!',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Your order for "$productName" has been placed successfully.',
                style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF161B22),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Column(
                  children: [
                    _buildInfoRow('Order ID:', orderId),
                    const SizedBox(height: 8),
                    _buildInfoRow('Total Paid:', '\$${totalPrice.toStringAsFixed(2)}'),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              PrimaryButton(
                title: 'Track Order',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ShipmentTrackingScreen(orderId: orderId, productName: productName),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  // Navigate back to the marketplace or dashboard
                  Navigator.popUntil(context, (route) => route.isFirst); // Go back to the very first screen (Dashboard)
                },
                child: const Text(
                  'Back to Marketplace',
                  style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
                ),
              ),
            ],
          ),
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
}