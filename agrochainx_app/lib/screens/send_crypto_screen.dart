import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/input_field.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';

class SendCryptoScreen extends StatefulWidget {
  const SendCryptoScreen({super.key});

  @override
  State<SendCryptoScreen> createState() => _SendCryptoScreenState();
}

class _SendCryptoScreenState extends State<SendCryptoScreen> {
  final TextEditingController _recipientAddressController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  // Placeholder data
  final String _selectedCurrency = 'AGROX';
  final double _availableBalance = 1000.00;

  @override
  void dispose() {
    _recipientAddressController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _sendFunds() {
    // TODO: Implement actual send logic (e.g., validate, sign transaction, API call)
    final String address = _recipientAddressController.text;
    final double? amount = double.tryParse(_amountController.text);
    final String note = _noteController.text;

    if (address.isEmpty || amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid address and amount.')),
      );
      return;
    }
    if (amount > _availableBalance) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Insufficient balance.')),
      );
      return;
    }

    print('Sending $amount $_selectedCurrency to $address with note: $note');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Transaction initiated (functionality to be implemented)!')),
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
          'Send Crypto',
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
              'Recipient Address',
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 8),
            InputField(
              controller: _recipientAddressController,
              placeholder: 'Enter wallet address or scan QR',
              suffixIcon: IconButton(
                icon: const Icon(Icons.qr_code_scanner, color: Color(0xFF1FBF75)),
                onPressed: () {
                  print('Scan QR tapped');
                  // TODO: Implement QR scanner
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('QR scanner functionality to be implemented!')),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'Amount',
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 8),
            InputField(
              controller: _amountController,
              placeholder: '0.00',
              keyboardType: TextInputType.number,
              suffixText: _selectedCurrency,
              suffixStyle: const TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E)),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Available: $_availableBalance $_selectedCurrency',
                style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 12),
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'Note (Optional)',
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 8),
            InputField(
              controller: _noteController,
              placeholder: 'Add a note for this transaction',
              maxLines: 3,
            ),
            const SizedBox(height: 40),

            PrimaryButton(
              title: 'Send $_selectedCurrency',
              onPressed: _sendFunds,
            ),
          ],
        ),
      ),
    );
  }
}