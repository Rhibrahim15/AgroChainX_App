import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/input_field.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';

class ConvertCryptoScreen extends StatefulWidget {
  const ConvertCryptoScreen({super.key});

  @override
  State<ConvertCryptoScreen> createState() => _ConvertCryptoScreenState();
}

class _ConvertCryptoScreenState extends State<ConvertCryptoScreen> {
  final TextEditingController _amountToConvertController = TextEditingController();
  final TextEditingController _amountToReceiveController = TextEditingController();

  String _fromCurrency = 'AGROX';
  String _toCurrency = 'USDT';
  final List<String> _availableCurrencies = ['AGROX', 'USDT', 'ETH', 'BTC']; // Placeholder

  double _exchangeRate = 2.2; // Example: 1 AGROX = 2.2 USDT

  @override
  void initState() {
    super.initState();
    _amountToConvertController.addListener(_calculateReceiveAmount);
  }

  @override
  void dispose() {
    _amountToConvertController.dispose();
    _amountToReceiveController.dispose();
    super.dispose();
  }

  void _calculateReceiveAmount() {
    final double? amount = double.tryParse(_amountToConvertController.text);
    if (amount != null && amount > 0) {
      // TODO: Fetch real exchange rate
      _amountToReceiveController.text = (amount * _exchangeRate).toStringAsFixed(2);
    } else {
      _amountToReceiveController.clear();
    }
  }

  void _swapCurrencies() {
    setState(() {
      final String temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
      _amountToConvertController.clear(); // Clear to re-calculate
      _amountToReceiveController.clear();
      // TODO: Re-fetch exchange rate for new pair
      // For now, reverse example rate
      _exchangeRate = 1 / _exchangeRate;
    });
  }

  void _convertFunds() {
    // TODO: Implement actual conversion logic
    final double? amount = double.tryParse(_amountToConvertController.text);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount to convert.')),
      );
      return;
    }
    print('Converting $amount $_fromCurrency to $_toCurrency');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Conversion initiated (functionality to be implemented)!')),
    );
    Navigator.pop(context); // Go back to wallet screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Convert Crypto',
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
              'You send',
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 8),
            InputField(
              controller: _amountToConvertController,
              placeholder: '0.00',
              keyboardType: TextInputType.number,
              suffixIcon: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _fromCurrency,
                  dropdownColor: const Color(0xFF161B22),
                  style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 16),
                  onChanged: (String? newValue) {
                    setState(() {
                      _fromCurrency = newValue!;
                      _amountToConvertController.clear();
                      _amountToReceiveController.clear();
                      // TODO: Update exchange rate based on new _fromCurrency
                    });
                  },
                  items: _availableCurrencies.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Center(
              child: IconButton(
                icon: const Icon(Icons.swap_vert, color: Color(0xFF1FBF75), size: 30),
                onPressed: _swapCurrencies,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'You receive',
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 8),
            InputField(
              controller: _amountToReceiveController,
              placeholder: '0.00',
              keyboardType: TextInputType.number,
              readOnly: true, // Amount to receive is calculated
              suffixIcon: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _toCurrency,
                  dropdownColor: const Color(0xFF161B22),
                  style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 16),
                  onChanged: (String? newValue) {
                    setState(() {
                      _toCurrency = newValue!;
                      _amountToConvertController.clear();
                      _amountToReceiveController.clear();
                      // TODO: Update exchange rate based on new _toCurrency
                    });
                  },
                  items: _availableCurrencies.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Center(
              child: Text(
                '1 $_fromCurrency = $_exchangeRate $_toCurrency',
                style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 13),
              ),
            ),
            const SizedBox(height: 40),

            PrimaryButton(
              title: 'Convert Funds',
              onPressed: _convertFunds,
            ),
          ],
        ),
      ),
    );
  }
}