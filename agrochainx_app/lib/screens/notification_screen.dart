import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Sample notification data
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': 'notif1',
      'title': 'Payment Received!',
      'message': 'You received 25.00 AGROX from John Doe.',
      'type': 'wallet',
      'date': 'Oct 29, 09:30 AM',
      'isRead': false,
    },
    {
      'id': 'notif2',
      'title': 'Order Delivered: Organic Wheat Grains',
      'message': 'Your order AGX-00101 has been successfully delivered.',
      'type': 'marketplace',
      'date': 'Oct 28, 02:15 PM',
      'isRead': false,
    },
    {
      'id': 'notif3',
      'title': 'New P2P Offer Available',
      'message': 'A new offer for AGROX at \$2.25 is available from Alice.',
      'type': 'p2p',
      'date': 'Oct 28, 10:00 AM',
      'isRead': true,
    },
    {
      'id': 'notif4',
      'title': 'Transaction Failed',
      'message': 'Your recent attempt to send 10 AGROX failed due to insufficient funds.',
      'type': 'wallet',
      'date': 'Oct 27, 04:00 PM',
      'isRead': true,
    },
    {
      'id': 'notif5',
      'title': 'AgrochainX System Update',
      'message': 'Important security updates have been applied. Please restart your app.',
      'type': 'system',
      'date': 'Oct 27, 08:00 AM',
      'isRead': true,
    },
     {
      'id': 'notif6',
      'title': 'Order Shipped: Fresh Red Tomatoes',
      'message': 'Your order AGX-00102 has been shipped and is on its way!',
      'type': 'marketplace',
      'date': 'Oct 27, 03:00 PM',
      'isRead': false,
    },
  ];

  void _markAsRead(String id) {
    setState(() {
      final index = _notifications.indexWhere((notif) => notif['id'] == id);
      if (index != -1) {
        _notifications[index]['isRead'] = true;
      }
    });
  }

  void _deleteAllNotifications() {
    setState(() {
      _notifications.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications deleted!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadNotifications = _notifications.where((notif) => !notif['isRead']).toList();
    final readNotifications = _notifications.where((notif) => notif['isRead']).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Notifications',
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
          if (_notifications.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_forever, color: Colors.white),
              onPressed: _deleteAllNotifications,
              tooltip: 'Clear All Notifications',
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? const Center(
              child: Text(
                'You have no notifications.',
                style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 16),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (unreadNotifications.isNotEmpty) ...[
                    const Text(
                      'Unread',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...unreadNotifications.map((notif) => _buildNotificationCard(notif)).toList(),
                    if (readNotifications.isNotEmpty) const SizedBox(height: 32),
                  ],
                  if (readNotifications.isNotEmpty) ...[
                    const Text(
                      'Read',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...readNotifications.map((notif) => _buildNotificationCard(notif)).toList(),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification) {
    bool isRead = notification['isRead'];
    IconData icon;
    Color iconColor;

    switch (notification['type']) {
      case 'wallet':
        icon = Icons.account_balance_wallet_outlined;
        iconColor = const Color(0xFF1FBF75);
        break;
      case 'marketplace':
        icon = Icons.store_outlined;
        iconColor = Colors.blue.shade400;
        break;
      case 'p2p':
        icon = Icons.people_alt_outlined;
        iconColor = Colors.purple.shade400;
        break;
      case 'system':
        icon = Icons.info_outline;
        iconColor = Colors.orange.shade400;
        break;
      default:
        icon = Icons.notifications_none;
        iconColor = const Color(0xFF8B949E);
    }

    return GestureDetector(
      onTap: () {
        _markAsRead(notification['id']);
        // TODO: Implement navigation to relevant screen based on notification type
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Notification "${notification['title']}" tapped!')),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: isRead ? const Color(0xFF161B22) : const Color(0xFF161B22).withOpacity(0.6), // Slightly different for unread
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(isRead ? 0.05 : 0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isRead ? 0.05 : 0.1),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification['title'],
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: isRead ? Colors.white70 : Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification['message'],
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: isRead ? const Color(0xFF8B949E) : Colors.white.withOpacity(0.8),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      notification['date'],
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        color: Color(0xFF8B949E),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (!isRead)
              Padding(
                padding: const EdgeInsets.only(left: 8.0, top: 4.0),
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1FBF75),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
