import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // For date formatting

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  // Simulated transaction data
  final List<Map<String, dynamic>> _transactions = [
    {
      'id': 'tx001',
      'type': 'Sent',
      'amount': -15.00,
      'currency': 'AGROX',
      'date': DateTime.now().subtract(const Duration(hours: 2)),
      'status': 'Completed',
      'recipient': '0xabc...123',
    },
    {
      'id': 'tx002',
      'type': 'Received',
      'amount': 2.50,
      'currency': 'AGROX',
      'date': DateTime.now().subtract(const Duration(days: 1, hours: 5)),
      'status': 'Completed',
      'sender': '0xdef...456',
    },
    {
      'id': 'tx003',
      'type': 'Deposit',
      'amount': 500.00,
      'currency': 'USD',
      'date': DateTime.now().subtract(const Duration(days: 3, hours: 10)),
      'status': 'Completed',
      'method': 'Bank Transfer',
    },
    {
      'id': 'tx004',
      'type': 'Withdrawal',
      'amount': -200.00,
      'currency': 'USD',
      'date': DateTime.now().subtract(const Duration(days: 5, hours: 1)),
      'status': 'Pending',
      'method': 'Bank Transfer',
    },
    {
      'id': 'tx005',
      'type': 'Received',
      'amount': 10.00,
      'currency': 'AGROX',
      'date': DateTime.now().subtract(const Duration(days: 7, hours: 15)),
      'status': 'Completed',
      'sender': '0xghi...789',
    },
     {
      'id': 'tx006',
      'type': 'Sent',
      'amount': -5.00,
      'currency': 'AGROX',
      'date': DateTime.now().subtract(const Duration(days: 10, hours: 3)),
      'status': 'Completed',
      'recipient': '0xklm...012',
    },
    {
      'id': 'tx007',
      'type': 'Deposit',
      'amount': 100.00,
      'currency': 'EUR',
      'date': DateTime.now().subtract(const Duration(days: 12, hours: 8)),
      'status': 'Failed',
      'method': 'Credit Card',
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
          'Transaction History',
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
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Filter transactions (to be implemented)')),
              );
            },
          ),
        ],
      ),
      body: _transactions.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.history, color: Color(0xFF8B949E), size: 60),
                  const SizedBox(height: 16),
                  Text(
                    'No Transactions Yet',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontFamily: 'Poppins',
                          color: const Color(0xFF8B949E),
                        ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your wallet activity will appear here.',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: Color(0xFF8B949E),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _transactions.length,
              itemBuilder: (context, index) {
                final transaction = _transactions[index];
                return _buildTransactionTile(transaction);
              },
            ),
    );
  }

  Widget _buildTransactionTile(Map<String, dynamic> transaction) {
    final bool isCredit = transaction['amount'] > 0;
    final Color amountColor = isCredit
        ? const Color(0xFF1FBF75) // Green for positive
        : Colors.red.shade400; // Red for negative
    final IconData icon = transaction['type'] == 'Sent'
        ? Icons.arrow_upward
        : transaction['type'] == 'Received'
            ? Icons.arrow_downward
            : transaction['type'] == 'Deposit'
                ? Icons.call_received
                : Icons.call_made; // Withdrawal

    final Color statusColor = transaction['status'] == 'Completed'
        ? Colors.green.shade600
        : transaction['status'] == 'Pending'
            ? Colors.orange.shade600
            : Colors.red.shade600;

    return Card(
      color: const Color(0xFF161B22), // Darker card background
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0, // No shadow for flat dark theme
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: amountColor, size: 28),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transaction['type'],
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 17,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        DateFormat('MMM dd, yyyy - hh:mm a').format(transaction['date']),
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
                      '${isCredit ? '+' : ''}${transaction['amount'].toStringAsFixed(2)} ${transaction['currency']}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: amountColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        transaction['status'],
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (transaction['recipient'] != null || transaction['sender'] != null) ...[
              const Divider(color: Colors.white10, height: 24),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      transaction['recipient'] != null
                          ? 'To: ${transaction['recipient']}'
                          : 'From: ${transaction['sender']}',
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: Color(0xFF8B949E),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'ID: ${transaction['id']}',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13,
                      color: Color(0xFF8B949E),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}