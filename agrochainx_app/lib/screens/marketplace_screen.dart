import 'package:flutter/material.';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:agrochainx_app/widgets/input_field.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';
import 'package:agrochainx_app/widgets/product_card.dart'; // Import the new ProductCard
import 'package:agrochainx_app/screens/product_detail_screen.dart'; // Import ProductDetailScreen


class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  // Original product listing controllers and state (moved to a dialog/FAB)
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  String? _selectedCategory;
  final List<String> _categories = ['Grains', 'Vegetables', 'Fruits', 'Livestock', 'Equipment', 'Other'];
  File? _productImage;

  // Sample Product Data
  final List<Map<String, dynamic>> _products = [
    {
      'id': 'p1',
      'name': 'Organic Wheat Grains',
      'description': 'High-quality organic wheat, ideal for baking and milling.',
      'price': '500.00',
      'unit': 'KG',
      'imageUrl': 'assets/images/wheat.jpg',
      'seller': 'FarmConnect Inc.',
      'location': 'Region A, Country X',
      'stock': 1000,
    },
    {
      'id': 'p2',
      'name': 'Fresh Red Tomatoes',
      'description': 'Locally grown, ripe and juicy tomatoes. Perfect for salads.',
      'price': '15.00',
      'unit': 'KG',
      'imageUrl': 'assets/images/tomatoes.jpg',
      'seller': 'Green Harvest Farms',
      'location': 'Region B, Country Y',
      'stock': 200,
    },
    {
      'id': 'p3',
      'name': 'Used Tractor - Model X',
      'description': 'Reliable used tractor, well-maintained. Ideal for medium-sized farms.',
      'price': '15000.00',
      'unit': 'Unit',
      'imageUrl': 'assets/images/tractor.jpg',
      'seller': 'AgroMachinery Ltd.',
      'location': 'Region C, Country Z',
      'stock': 1,
    },
    {
      'id': 'p4',
      'name': 'Fresh Cow Milk',
      'description': 'Pure, unpasteurized cow milk from healthy, grass-fed cows.',
      'price': '2.50',
      'unit': 'Liter',
      'imageUrl': 'assets/images/milk.jpg',
      'seller': 'Dairy Delights',
      'location': 'Region D, Country W',
      'stock': 500,
    },
  ];


  Future<void> _pickProductImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _productImage = File(pickedFile.path);
      });
      print('Product image picked: ${pickedFile.path}');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product image selected! (Upload to backend needed)')),
      );
    }
  }

  void _listProduct() {
    if (_productNameController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _priceController.text.isEmpty ||
        _selectedCategory == null ||
        _productImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields and select an image.')),
      );
      return;
    }

    final newProductId = 'p${_products.length + 1}';
    final newProduct = {
      'id': newProductId,
      'name': _productNameController.text,
      'description': _descriptionController.text,
      'price': _priceController.text,
      'unit': 'Unit', // Simplified for now
      'imageUrl': _productImage!.path, // Use the picked image path
      'seller': 'Current User', // Placeholder for logged-in user
      'location': 'Unknown Location',
      'stock': 100, // Default stock
    };

    setState(() {
      _products.add(newProduct);
    });

    print('Listing product:');
    print('Name: ${_productNameController.text}');
    print('Description: ${_descriptionController.text}');
    print('Price: ${_priceController.text}');
    print('Category: $_selectedCategory');
    print('Image Path: ${_productImage?.path ?? "No image"}');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Product listed successfully!')),
    );

    // Clear fields after submission
    _productNameController.clear();
    _descriptionController.clear();
    _priceController.clear();
    setState(() {
      _selectedCategory = null;
      _productImage = null;
    });
    Navigator.pop(context); // Close the dialog
  }

  @override
  void dispose() {
    _productNameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _showAddProductDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Allows content to take full height
      backgroundColor: const Color(0xFF0D1117),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder( // Use StatefulBuilder to update dialog's state
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                top: 24,
                left: 24,
                right: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24, // Adjust for keyboard
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'List Your Product',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: () async {
                        final ImagePicker picker = ImagePicker();
                        final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
                        if (pickedFile != null) {
                          setModalState(() { // Update state specific to this dialog
                            _productImage = File(pickedFile.path);
                          });
                        }
                      },
                      child: Container(
                        height: 150,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFF161B22),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.1)),
                          image: _productImage != null
                              ? DecorationImage(
                                  image: FileImage(_productImage!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: _productImage == null
                            ? const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.camera_alt_outlined, color: Color(0xFF8B949E), size: 40),
                                  SizedBox(height: 8),
                                  Text(
                                    'Upload Product Image',
                                    style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 16),
                                  ),
                                ],
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      controller: _productNameController,
                      placeholder: 'Product Name',
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      controller: _descriptionController,
                      placeholder: 'Description',
                      maxLines: 3,
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      controller: _priceController,
                      placeholder: 'Price (e.g., 50.00)',
                      keyboardType: TextInputType.number,
                      prefixText: '\$',
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFF161B22).withOpacity(0.4),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: _selectedCategory,
                          hint: const Text(
                            'Select Category',
                            style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E)),
                          ),
                          icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                          dropdownColor: const Color(0xFF161B22),
                          style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 16),
                          onChanged: (String? newValue) {
                            setModalState(() { // Update state specific to this dialog
                              _selectedCategory = newValue;
                            });
                          },
                          items: _categories.map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    PrimaryButton(
                      title: 'List Product',
                      onPressed: _listProduct,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Marketplace',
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
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              print('Search tapped');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search functionality to be implemented!')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: () {
              print('Filter tapped');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Filter functionality to be implemented!')),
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
            Text(
              'Featured Products',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true, // Important for nested ListView in SingleChildScrollView
              physics: const NeverScrollableScrollPhysics(), // Disable scrolling of inner ListView
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final product = _products[index];
                return ProductCard(
                  imageUrl: product['imageUrl'],
                  productName: product['name'],
                  price: product['price'],
                  unit: product['unit'],
                  sellerName: product['seller'],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailScreen(product: product),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddProductDialog, // Show dialog to add product
        label: const Text('Sell Product', style: TextStyle(fontFamily: 'Inter', color: Colors.white)),
        icon: const Icon(Icons.add, color: Colors.white),
        backgroundColor: const Color(0xFF1FBF75),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat, // Center the FAB
    );
  }
}