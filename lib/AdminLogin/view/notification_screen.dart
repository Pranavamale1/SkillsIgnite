import 'package:flutter/material.dart';

/// The screen dedicated to displaying and managing user notifications.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Mock Notification Data
  List<Map<String, dynamic>> _notifications = [
    {
      'id': 1,
      'title': 'New Student Registration',
      'body': 'User Jane Doe has successfully registered for the program.',
      'time': '5 min ago',
      'icon': Icons.person_add,
      'color': Colors.green,
      'isRead': false,
    },
    {
      'id': 2,
      'title': 'Hackathon Deadline Approaching',
      'body': 'The "AI Challenge" submission window closes in 48 hours.',
      'time': '1 hour ago',
      'icon': Icons.rocket_launch,
      'color': Colors.orange,
      'isRead': false,
    },
    {
      'id': 3,
      'title': 'System Maintenance',
      'body': 'Scheduled downtime tonight from 2:00 AM to 4:00 AM UTC.',
      'time': 'Yesterday',
      'icon': Icons.settings_backup_restore,
      'color': Colors.blueGrey,
      'isRead': true,
    },
    {
      'id': 4,
      'title': 'New Report Available',
      'body': 'Q3 Enrollment Analytics report is ready for download.',
      'time': '2 days ago',
      'icon': Icons.bar_chart,
      'color': Colors.indigo,
      'isRead': true,
    },
  ];

  // Function to mark a single notification as read/unread
  void _toggleReadStatus(int id) {
    setState(() {
      final index = _notifications.indexWhere((n) => n['id'] == id);
      if (index != -1) {
        _notifications[index]['isRead'] = !_notifications[index]['isRead'];
      }
    });
  }

  // Function to mark all unread notifications as read
  void _markAllAsRead() {
    setState(() {
      _notifications =
          _notifications.map((n) {
            if (n['isRead'] == false) {
              n['isRead'] = true;
            }
            return n;
          }).toList();
    });
  }

  // Helper method to build a single notification tile
  Widget _buildNotificationTile(Map<String, dynamic> notification) {
    final bool isRead = notification['isRead'];
    final Color iconColor = notification['color'] as Color;

    return Dismissible(
      key: ValueKey(notification['id']),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        setState(() {
          _notifications.removeWhere((n) => n['id'] == notification['id']);
        });
        // Optional: Show a Snackbar to undo the dismissal
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${notification['title']} dismissed'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      background: Container(
        color: Colors.red.shade700,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 8),
        elevation: isRead ? 0.5 : 2,
        color: isRead ? Colors.white : Colors.blue.shade50, // Highlight unread
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              notification['icon'] as IconData,
              color: iconColor,
              size: 24,
            ),
          ),
          title: Text(
            notification['title'].toString(),
            style: TextStyle(
              fontWeight: isRead ? FontWeight.w500 : FontWeight.w700,
              color: isRead ? Colors.black87 : Colors.black,
            ),
          ),
          subtitle: Text(
            notification['body'].toString(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isRead ? Colors.grey.shade600 : Colors.black54,
              fontSize: 13,
            ),
          ),
          trailing: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                notification['time'].toString(),
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              if (!isRead)
                Icon(Icons.circle, color: Colors.blue.shade600, size: 10),
            ],
          ),
          onTap: () => _toggleReadStatus(notification['id']),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int unreadCount =
        _notifications.where((n) => n['isRead'] == false).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: const Color(0xFF152A4A),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: unreadCount > 0 ? _markAllAsRead : null,
            child: Text(
              'Mark All as Read',
              style: TextStyle(
                color: unreadCount > 0 ? Colors.white : Colors.white54,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body:
          _notifications.isEmpty
              ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.notifications_off, size: 60, color: Colors.grey),
                    SizedBox(height: 10),
                    Text(
                      "You're all caught up!",
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  ],
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _notifications.length,
                itemBuilder: (context, index) {
                  return _buildNotificationTile(_notifications[index]);
                },
              ),
    );
  }
}
