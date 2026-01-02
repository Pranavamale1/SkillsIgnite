import 'dart:ui';
import 'package:educourse/student_login/community_hub/widgets/student_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'tabs/feed_tab.dart';
import 'tabs/teams_tab.dart';
import 'tabs/my_posts_tab.dart';

import 'widgets/create_post_sheet.dart';
import 'services/firebase_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:cloud_firestore/cloud_firestore.dart';

class CommunityHubPage extends StatefulWidget {
  final int initialIndex;
  final bool isCompanyView;

  const CommunityHubPage({
    super.key,
    this.initialIndex = 0,
    this.isCompanyView = false,
  });

  @override
  State<CommunityHubPage> createState() => _CommunityHubPageState();
}

class _CommunityHubPageState extends State<CommunityHubPage> {
  late int _selectedIndex;

  final FirebaseService _firebaseService = FirebaseService();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openCreatePostModal() {
    if (_auth.currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please log in to create a post.')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CreatePostSheet(firebaseService: _firebaseService),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final Color secondaryColor = Theme.of(context).colorScheme.secondary;
    final Color unselectedColor = Theme.of(context).unselectedWidgetColor;
    final Color shadowColor = Theme.of(context).shadowColor;

    final Color scaffoldColor =
        isDarkMode ? const Color(0xFF121212) : const Color(0xFFF5F5F7);
    final Color navBarColor =
        isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;

    final List<Widget> _widgetOptions = <Widget>[
      FeedTab(firebaseService: _firebaseService),
      TeamsTab(firebaseService: _firebaseService),
      MyPostsTab(firebaseService: _firebaseService),
      NotificationsTab(firebaseService: _firebaseService),
    ];

    return Scaffold(
      backgroundColor: scaffoldColor,
      appBar: AppBar(
        title: Text(
          widget.isCompanyView
              ? 'Student Community (Company)'
              : 'Student Community',
          style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF163968),
        foregroundColor: Colors.white,
        elevation: 0.5,
        shadowColor: shadowColor.withOpacity(0.1),
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.search),
            onPressed: () {
              /* TODO: Search */
            },
          ),
          // Profile Button
          if (!widget.isCompanyView)
            IconButton(
              icon: const Icon(LucideIcons.user),
              onPressed: () {
                final String? currentUserId = _auth.currentUser?.uid;
                if (currentUserId != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) =>
                              StudentProfileScreen(userId: currentUserId),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please log in to view your profile.'),
                    ),
                  );
                }
              },
            )
          else
            // Company logo/icon
            IconButton(
              icon: const Icon(LucideIcons.building),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Viewing Company Dashboard (WIP)'),
                  ),
                );
              },
            ),
        ],
      ),

      body: IndexedStack(index: _selectedIndex, children: _widgetOptions),

      // 🎯 FAB LOCATION FIX:
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      floatingActionButton: FloatingActionButton(
        onPressed: _openCreatePostModal,
        elevation: 4.0,
        shape: const CircleBorder(),
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                primaryColor,
                Color.lerp(primaryColor, secondaryColor, 0.6)!,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.4),
                blurRadius: 10.0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(LucideIcons.plus, color: Colors.white, size: 28),
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        color: navBarColor,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        elevation: 2.0,
        shadowColor: shadowColor.withOpacity(0.1),
        child: SizedBox(
          height: 60.0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              _buildBottomNavItem(
                icon:
                    _selectedIndex == 0
                        ? LucideIcons.layoutGrid
                        : LucideIcons.layoutGrid,
                label: 'Feed',
                index: 0,
                color: _selectedIndex == 0 ? primaryColor : unselectedColor,
              ),
              _buildBottomNavItem(
                icon:
                    _selectedIndex == 1
                        ? LucideIcons.briefcase
                        : LucideIcons.briefcase,
                label: 'Opps',
                index: 1,
                color: _selectedIndex == 1 ? primaryColor : unselectedColor,
              ),
              const SizedBox(width: 40),
              _buildBottomNavItem(
                icon:
                    _selectedIndex == 2
                        ? LucideIcons.fileText
                        : LucideIcons.fileText,
                label: 'My Posts',
                index: 2,
                color: _selectedIndex == 2 ? primaryColor : unselectedColor,
              ),
              _buildBottomNavItem(
                icon: _selectedIndex == 3 ? LucideIcons.bell : LucideIcons.bell,
                label: 'Alerts',
                index: 3,
                color: _selectedIndex == 3 ? primaryColor : unselectedColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required int index,
    required Color color,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () => _onItemTapped(index),
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w500,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Dynamic Alerts/Notifications Tab ---
class NotificationsTab extends StatelessWidget {
  final FirebaseService firebaseService;
  const NotificationsTab({super.key, required this.firebaseService});

  IconData _getIcon(String type) {
    switch (type) {
      case 'Like':
        return LucideIcons.heart;
      case 'Comment':
        return LucideIcons.messageSquare;
      case 'New Post':
        return LucideIcons.fileText;
      case 'Application':
        return LucideIcons.briefcase;
      case 'System':
        return LucideIcons.bellRing;
      default:
        return LucideIcons.bell;
    }
  }

  Color _getColor(String type) {
    switch (type) {
      case 'Like':
        return Colors.red;
      case 'Comment':
        return Colors.blue;
      case 'New Post':
        return Colors.orange;
      case 'Application':
        return Colors.green.shade600;
      case 'System':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final userId = firebaseService.currentUserId;
    if (userId == null) {
      return const Center(child: Text('Please log in to see your alerts.'));
    }

    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: firebaseService.getAlertsStream(userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error loading alerts: ${snapshot.error}'));
        }

        final alerts = snapshot.data ?? [];

        if (alerts.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.bellOff, size: 40, color: Colors.grey),
                SizedBox(height: 10),
                Text(
                  'No new notifications',
                  style: TextStyle(color: Colors.grey, fontFamily: 'Poppins'),
                ),
              ],
            ),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(12.0),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 4.0,
                vertical: 8.0,
              ),
              child: Text(
                'Recent Alerts (${alerts.length})',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            ...alerts.map((alert) {
              final String type = alert['type'] ?? 'Unknown';
              final DateTime timestamp =
                  (alert['timestamp'] is Timestamp)
                      ? (alert['timestamp'] as Timestamp).toDate()
                      : DateTime.now();
              final String timeAgo = timeago.format(timestamp);
              final String message =
                  alert['message'] ?? 'New activity occurred.';
              final bool isRead = alert['isRead'] ?? false;

              return ListTile(
                leading: Icon(_getIcon(type), color: _getColor(type)),
                title: Text(
                  message,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                  ),
                ),
                subtitle: Text(timeAgo),
                trailing:
                    isRead
                        ? null
                        : const Icon(Icons.circle, size: 8, color: Colors.red),
                tileColor: isRead ? null : Colors.blue.shade50.withOpacity(0.3),
                onTap: () {
                  // TODO: Mark as read and navigate to post/profile
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Viewing alert tapped.')),
                  );
                },
              );
            }).toList(),
          ],
        );
      },
    );
  }
}
