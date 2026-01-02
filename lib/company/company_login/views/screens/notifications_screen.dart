// lib/views/screens/notifications_screen.dart (UPDATED - Functional Routing)

import 'package:educourse/company/company_login/views/screens/applicants/applicant_profile_screen.dart';
import 'package:educourse/company/company_login/views/screens/hackathons/hackathon_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';
import '../widgets/top_app_bar.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  // Mock list of notification data (UPDATED with route data)
  final List<Map<String, dynamic>> notifications = const [
    {
      'title': 'New Applicant',
      'subtitle': 'Rahul Sharma applied for Software Engineer.',
      'icon': LucideIcons.userPlus,
      'time': '1 min ago',
      'color': Color(0xFF4CAF50),
      'type': 'applicant',
      'targetId': '1', // Corresponds to Rahul Sharma's ID
    },
    {
      'title': 'Status Change',
      'subtitle': 'Priya Patel was shortlisted for an interview.',
      'icon': LucideIcons.checkCircle2,
      'time': '30 min ago',
      'color': AppTheme.primaryColor,
      'type': 'applicant',
      'targetId': '2', // Corresponds to Priya Patel's ID
    },
    {
      'title': 'Hackathon Update',
      'subtitle': 'AI Innovation Challenge judging is now live.',
      'icon': LucideIcons.trophy,
      'time': '1 hr ago',
      'color': AppTheme.secondaryColor,
      'type': 'hackathon',
      'targetId': '1', // Corresponds to Hackathon ID 1
    },
  ];

  // --- CORE ROUTING LOGIC ---
  void _handleTap(BuildContext context, Map<String, dynamic> data) {
    Widget? destination;

    switch (data['type']) {
      case 'applicant':
        // Navigate to the specific applicant's profile
        destination = ApplicantProfileScreen(
          applicantId: data['targetId'] as String,
        );
        break;
      case 'hackathon':
        // Navigate to the specific hackathon's detail page
        destination = HackathonDetailScreen(
          hackathonId: data['targetId'] as String,
        );
        break;
      // case 'test': (Logic for test screens would go here)
    }

    if (destination != null) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => destination!));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopAppBar(
        title: 'Notifications',
        onBackPressed: () => Navigator.pop(context),
        centerTitle: true, backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: notifications.isEmpty
          ? const Center(child: Text('You are all caught up!'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: notifications
                  .map(
                    (n) => _NotificationCard(
                      data: n,
                      onTap: () => _handleTap(context, n),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onTap;

  const _NotificationCard({required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap, // Executes the routing function
        borderRadius: BorderRadius.circular(16),
        child: ListTile(
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: data['color'].withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(data['icon'], color: data['color'], size: 24),
          ),
          title: Text(
            data['title'],
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          subtitle: Text(
            '${data['subtitle']} \u2022 ${data['time']}',
            style: TextStyle(color: AppTheme.mutedForeground),
          ),
          trailing: const Icon(LucideIcons.chevronRight, size: 18),
        ),
      ),
    );
  }
}

// Note: Requires TopAppBar to be correctly implemented for the back button and styling.
