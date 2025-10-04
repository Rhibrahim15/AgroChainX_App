import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart'; // For QR code generation
import 'package:flutter/services.dart'; // For Clipboard

class ReceiveCryptoScreen extends StatefulWidget {
  const ReceiveCryptoScreen({super.key});

  @override
  State<ReceiveCryptoScreen> createState() => _ReceiveCryptoScreenState();
}

class _ReceiveCryptoScreenState extends State<ReceiveCryptoScreen> {
  final String _walletAddress = '0x1A2b3c4D5e6F7a8B9c0D1e2F3a4B5c6D7e8F9a0B'; // Placeholder
  final String _selectedCurrency = 'AGROX';

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: _walletAddress));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Wallet address copied to clipboard!')),
    );
  }

  void _shareAddress() {
    // TODO: Implement actual share functionality (e.g., Share.share())
    print('Share address tapped');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Share functionality to be implemented!')),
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
          'Receive Crypto',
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Your $_selectedCurrency Address',
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 24),

            // QR Code display
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white, // QR code background should be light
                borderRadius: BorderRadius.circular(16),
              ),
              child: QrImageView(
                data: _walletAddress,
                version: QrVersions.auto,
                size: 200.0,
                // backgroundColor: Colors.white, // Can be set here
                foregroundColor: Colors.black, // QR code color
              ),
            ),
            const SizedBox(height: 24),

            // Wallet Address display
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF161B22),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Text(
                _walletAddress,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Action Buttons (Copy, Share)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _copyToClipboard,
                  icon: const Icon(Icons.copy, color: Colors.white),
                  label: const Text('Copy Address', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1FBF75),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: _shareAddress,
                  icon: const Icon(Icons.share, color: Colors.white),
                  label: const Text('Share', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF161B22),
                    side: const BorderSide(color: Color(0xFF8B949E)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),

            const Text(
              'Only send AGROX to this address. Sending other assets may result in permanent loss.',
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: 'Inter', color: Colors.redAccent, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}