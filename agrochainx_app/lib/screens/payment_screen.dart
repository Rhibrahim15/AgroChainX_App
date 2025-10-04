import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';
import 'package:agrochainx_app/screens/payment_success_screen.dart'; // Import PaymentSuccessScreen


class PaymentScreen extends StatefulWidget {
  final Map<String, dynamic> product;
  final int quantity;
  final double totalPrice;

  const PaymentScreen({
    super.key,
    required this.product,
    required this.quantity,
    required this.totalPrice,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedPaymentMethod;
  final List<String> _paymentMethods = ['Wallet Balance (AGROX)', 'Credit/Debit Card', 'Bank Transfer'];

  void _processPayment() {
    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a payment method.')),
      );
      return;
    }

    // TODO: Implement actual payment processing logic
    print('Processing payment for ${widget.product['name']} x ${widget.quantity} via $_selectedPaymentMethod');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Processing payment via $_selectedPaymentMethod...')),
    );

    // Simulate payment success
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PaymentSuccessScreen(
            productName: widget.product['name'],
            totalPrice: widget.totalPrice,
            orderId: 'AGX-${DateTime.now().millisecondsSinceEpoch}', // Placeholder order ID
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Checkout',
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
            // Order Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF161B22),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Order Summary',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                  const Divider(color: Color(0xFF8B949E), height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${widget.product['name']} x ${widget.quantity}',
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 16, color: Color(0xFF8B949E)),
                      ),
                      Text(
                        '\$${(double.parse(widget.product['price']) * widget.quantity).toStringAsFixed(2)}',
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 16, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Shipping Fee',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 16, color: Color(0xFF8B949E)),
                      ),
                      Text(
                        '\$5.00', // Example fixed shipping fee
                        style: TextStyle(fontFamily: 'Inter', fontSize: 16, color: Colors.white),
                      ),
                    ],
                  ),
                  const Divider(color: Color(0xFF8B949E), height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Payment',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '\$${(widget.totalPrice + 5.00).toStringAsFixed(2)}', // Add shipping to total
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                          color: Color(0xFF1FBF75),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Payment Method Selection
            const Text(
              'Select Payment Method',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            ..._paymentMethods.map((method) => Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: _buildPaymentMethodTile(method),
            )).toList(),
            const SizedBox(height: 40),

            PrimaryButton(
              title: 'Proceed to Payment',
              onPressed: _processPayment,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodTile(String method) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPaymentMethod = method;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _selectedPaymentMethod == method ? const Color(0xFF1FBF75).withOpacity(0.2) : const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _selectedPaymentMethod == method ? const Color(0xFF1FBF75) : Colors.white.withOpacity(0.1),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(
              _getIconForPaymentMethod(method),
              color: _selectedPaymentMethod == method ? const Color(0xFF1FBF75) : const Color(0xFF8B949E),
              size: 30,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                method,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: _selectedPaymentMethod == method ? const Color(0xFF1FBF75) : Colors.white,
                ),
              ),
            ),
            if (_selectedPaymentMethod == method)
              const Icon(Icons.check_circle, color: Color(0xFF1FBF75), size: 24),
          ],
        ),
      ),
    );
  }

  IconData _getIconForPaymentMethod(String method) {
    switch (method) {
      case 'Wallet Balance (AGROX)':
        return Icons.account_balance_wallet_outlined;
      case 'Credit/Debit Card':
        return Icons.credit_card;
      case 'Bank Transfer':
        return Icons.account_balance;
      default:
        return Icons.payment;
    }
  }
}