import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';
import 'package:agrochainx_app/screens/payment_screen.dart'; // Import PaymentScreen

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  void _increaseQuantity() {
    setState(() {
      if (_quantity < widget.product['stock']) { // Assuming 'stock' exists in product map
        _quantity++;
      }
    });
  }

  void _decreaseQuantity() {
    setState(() {
      if (_quantity > 1) {
        _quantity--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final double totalPrice = double.parse(widget.product['price']) * _quantity;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: Text(
          widget.product['name'],
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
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
            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                widget.product['imageUrl'],
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 250,
                    color: Colors.grey.shade800,
                    child: const Center(
                      child: Icon(Icons.broken_image, color: Colors.white70, size: 50),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // Product Name
            Text(
              widget.product['name'],
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),

            // Price and Unit
            Row(
              children: [
                const Icon(Icons.currency_bitcoin, color: Color(0xFF1FBF75), size: 24),
                const SizedBox(width: 8),
                Text(
                  '${widget.product['price']} / ${widget.product['unit']}',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Color(0xFF1FBF75),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Seller Info
            Row(
              children: [
                const Icon(Icons.person_outline, color: Color(0xFF8B949E), size: 20),
                const SizedBox(width: 8),
                Text(
                  'Seller: ${widget.product['seller']}',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    color: Color(0xFF8B949E),
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.location_on_outlined, color: Color(0xFF8B949E), size: 20),
                const SizedBox(width: 8),
                Text(
                  '${widget.product['location']}',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    color: Color(0xFF8B949E),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Product Description
            Text(
              'Description',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.product['description'],
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                color: Color(0xFF8B949E),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),

            // Quantity Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Quantity (${widget.product['unit']})',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFF161B22),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove_circle_outline, color: _quantity > 1 ? const Color(0xFF1FBF75) : Colors.grey),
                        onPressed: _decreaseQuantity,
                      ),
                      Text(
                        '$_quantity',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.add_circle_outline, color: _quantity < widget.product['stock'] ? const Color(0xFF1FBF75) : Colors.grey),
                        onPressed: _increaseQuantity,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Total Price and Buy Now Button
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF161B22),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Price',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 18, color: Color(0xFF8B949E)),
                      ),
                      Text(
                        '\$${totalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                          color: Color(0xFF1FBF75),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    title: 'Buy Now',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PaymentScreen(
                            product: widget.product,
                            quantity: _quantity,
                            totalPrice: totalPrice,
                          ),
                        ),
                      );
                    },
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