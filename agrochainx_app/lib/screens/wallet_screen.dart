import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/primary_button.dart'; // Ensure this widget is correctly defined
import 'package:agrochainx_app/screens/send_crypto_screen.dart'; // Import Send screen
import 'package:agrochainx_app/screens/receive_crypto_screen.dart'; // Import Receive screen
import 'package:agrochainx_app/screens/convert_crypto_screen.dart'; // Import Convert screen
import 'package:agrochainx_app/screens/funding_screen.dart'; // Import Funding screen
import 'package:agrochainx_app/screens/p2p_trading_screen.dart'; // Import P2P screen
import 'package:agrochainx_app/screens/transaction_history_screen.dart'; // Import the new screen
import 'package:agrochainx_app/screens/transaction_history_screen.dart'; // Import the new screen


class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _showBalance = true;

  final double _mainBalance = 5678.90;
  final String _mainCurrency = 'AGROX';
  final double _fiatEquivalent = 12500.50;
  final String _fiatCurrency = 'USD';

  final List<Map<String, dynamic>> _transactions = [
    {'type': 'Received', 'amount': '25.00 AGROX', 'fiat': '\$55.20', 'date': '2023-10-26 14:30', 'status': 'Completed', 'isCredit': true, 'icon': Icons.arrow_downward},
    {'type': 'Sent', 'amount': '10.50 AGROX', 'fiat': '\$23.10', 'date': '2023-10-25 09:15', 'status': 'Completed', 'isCredit': false, 'icon': Icons.arrow_upward},
    {'type': 'Received', 'amount': '50.00 AGROX', 'fiat': '\$110.00', 'date': '2023-10-24 18:00', 'status': 'Completed', 'isCredit': true, 'icon': Icons.arrow_downward},
    {'type': 'Converted', 'amount': '1.0 ETH', 'fiat': '\$1800.00', 'date': '2023-10-23 11:45', 'status': 'Completed', 'isCredit': false, 'icon': Icons.sync_alt},
    {'type': 'Funding', 'amount': '\$500.00 USD', 'fiat': '', 'date': '2023-10-22 09:00', 'status': 'Completed', 'isCredit': true, 'icon': Icons.wallet},
    {'type': 'P2P Sale', 'amount': '30.00 AGROX', 'fiat': '\$66.00', 'date': '2023-10-21 16:20', 'status': 'Pending', 'isCredit': false, 'icon': Icons.people_alt},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'My Wallet',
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
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --- Main Balance Card ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1FBF75), Color(0xFF168F55)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Balance',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _showBalance
                                      ? '$_mainBalance $_mainCurrency'
                                      : '***** $_mainCurrency',
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 32,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _showBalance
                                      ? 'Approx. $_fiatCurrency ${(_fiatEquivalent).toStringAsFixed(2)}'
                                      : 'Approx. $_fiatCurrency *****',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            IconButton(
                              icon: Icon(
                                _showBalance ? Icons.visibility : Icons.visibility_off,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                setState(() {
                                  _showBalance = !_showBalance;
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildWalletActionButton(Icons.arrow_upward, 'Send', () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const SendCryptoScreen()));
                            }),
                            _buildWalletActionButton(Icons.arrow_downward, 'Receive', () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ReceiveCryptoScreen()));
                            }),
                            _buildWalletActionButton(Icons.sync_alt, 'Convert', () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ConvertCryptoScreen()));
                            }),
                            _buildWalletActionButton(Icons.credit_card, 'Funding', () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const FundingScreen()));
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

            // --- Wallet Balance Section (usually at the top) ---
            // Find where you display the balance and action buttons (Fund, Send, Request)
            // Example: after the 'Request' button or as a new row/section.

            // Let's add it after the existing action buttons (Fund, Send, Request)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(Icons.add_circle_outline, 'Fund', () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Fund Wallet functionality')),
                  );
                }),
                _buildActionButton(Icons.arrow_upward, 'Send', () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Send Funds functionality')),
                  );
                }),
                _buildActionButton(Icons.arrow_downward, 'Request', () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Request Funds functionality')),
                  );
                }),
              ],
            ),
            const SizedBox(height: 32), // Add some space

            // NEW: Transaction History Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TransactionHistoryScreen()),
                  );
                },
                icon: const Icon(Icons.history, color: Color(0xFF1FBF75)),
                label: const Text(
                  'View Transaction History',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    color: Color(0xFF1FBF75),
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF1FBF75).withOpacity(0.5), width: 1),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32), // Add more space before the next section


                  // --- P2P Trading Section ---
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161B22),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.people_alt, color: Color(0xFF1FBF75), size: 30),
                            SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'P2P Trading',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Trade directly with other users',
                                  style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.arrow_forward_ios, color: Color(0xFF8B949E)),
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const P2PTradingScreen()));
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          // --- Tab Bar for Transactions ---
          Flexible(
            child: Column(
              children: [
                Container(
                  color: const Color(0xFF0D1117),
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: const Color(0xFF1FBF75),
                    labelColor: const Color(0xFF1FBF75),
                    unselectedLabelColor: const Color(0xFF8B949E),
                    labelStyle: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold),
                    tabs: const [
                      Tab(text: 'All Activity'),
                      Tab(text: 'Open Orders'),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      // All Activity Tab
                      ListView.builder(
                        padding: const EdgeInsets.all(16.0),
                        itemCount: _transactions.length,
                        itemBuilder: (context, index) {
                          final transaction = _transactions[index];
                          return _buildTransactionTile(transaction);
                        },
                      ),
                      // Open Orders Tab
                      ListView.builder(
                        padding: const EdgeInsets.all(16.0),
                        itemCount: _transactions.where((t) => t['status'] == 'Pending').length,
                        itemBuilder: (context, index) {
                          final openOrder = _transactions.where((t) => t['status'] == 'Pending').toList()[index];
                          return _buildTransactionTile(openOrder);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWalletActionButton(IconData icon, String label, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              color: Colors.white,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionTile(Map<String, dynamic> transaction) {
    Color amountColor = transaction['isCredit'] ? Colors.green.shade400 : Colors.red.shade400;
    IconData icon = transaction['icon'];

    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: transaction['isCredit'] ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: amountColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${transaction['type']}',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${transaction['date']}',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    color: Color(0xFF8B949E),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${transaction['isCredit'] ? '+' : '-'}\t${transaction['amount']}',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: amountColor,
                ),
              ),
              if (transaction['fiat'] != '') ...[
                const SizedBox(height: 4),
                Text(
                  transaction['fiat'],
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    color: Color(0xFF8B949E),
                    fontSize: 12,
                  ),
                ),
              ],
              if (transaction['status'] == 'Pending') ...[
                const SizedBox(height: 4),
                Text(
                  transaction['status'],
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    color: Colors.orange,
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}