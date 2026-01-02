import 'package:flutter/material.dart';
import 'gradient_card.dart';
import 'metric_card.dart';
import 'activity_card.dart';

class DashboardOverview extends StatefulWidget {
  final bool isDark;

  const DashboardOverview({super.key, required this.isDark});

  @override
  State<DashboardOverview> createState() => _DashboardOverviewState();
}

class _DashboardOverviewState extends State<DashboardOverview>
    with TickerProviderStateMixin {
  late AnimationController _statsController;
  late Animation<double> _statsAnimation;

  final Map<String, dynamic> _dashboardStats = {
    'totalStudents': 2847,
    'activeStudents': 2234,
    'totalCompanies': 156,
    'activeCompanies': 134,
    'totalJobs': 89,
    'activeJobs': 67,
    'totalHackathons': 12,
    'ongoingHackathons': 3,
    'pendingQueries': 23,
    'resolvedToday': 15,
  };

  final List<Map<String, dynamic>> _recentActivities = [
    {
      'type': 'student',
      'message': 'New student registration: Sarah Chen',
      'time': '5 minutes ago',
      'icon': Icons.person_add,
      'color': const Color(0xFF3B82F6),
    },
    {
      'type': 'company',
      'message': 'TechCorp posted a new job opening',
      'time': '12 minutes ago',
      'icon': Icons.business,
      'color': const Color(0xFF10B981),
    },
    {
      'type': 'hackathon',
      'message': 'AI Innovation Challenge started',
      'time': '1 hour ago',
      'icon': Icons.emoji_events,
      'color': const Color(0xFFF59E0B),
    },
    {
      'type': 'query',
      'message': 'Query #1234 marked as resolved',
      'time': '2 hours ago',
      'icon': Icons.check_circle,
      'color': const Color(0xFF06D6A0),
    },
  ];

  @override
  void initState() {
    super.initState();
    _statsController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _statsAnimation = CurvedAnimation(
      parent: _statsController,
      curve: Curves.easeOutBack,
    );
    _statsController.forward();
  }

  @override
  void dispose() {
    _statsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          GradientCard(
            gradient: const LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.admin_panel_settings,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome back, Admin!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Here\'s what\'s happening with your platform today',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Quick Stats
          Text(
            'Quick Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: widget.isDark ? Colors.white : Colors.grey.shade800,
            ),
          ),
          const SizedBox(height: 16),
          AnimatedBuilder(
            animation: _statsAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _statsAnimation.value,
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                  children: [
                    MetricCard(
                      title: 'Total Students',
                      value: '${_dashboardStats['totalStudents']}',
                      subtitle: '${_dashboardStats['activeStudents']} active',
                      icon: Icons.school,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF3B82F6), Color(0xFF06B6D4)],
                      ),
                      isDark: widget.isDark,
                    ),
                    MetricCard(
                      title: 'Companies',
                      value: '${_dashboardStats['totalCompanies']}',
                      subtitle: '${_dashboardStats['activeCompanies']} active',
                      icon: Icons.business,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF10B981), Color(0xFF06D6A0)],
                      ),
                      isDark: widget.isDark,
                    ),
                    MetricCard(
                      title: 'Job Openings',
                      value: '${_dashboardStats['totalJobs']}',
                      subtitle: '${_dashboardStats['activeJobs']} active',
                      icon: Icons.work,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                      ),
                      isDark: widget.isDark,
                    ),
                    MetricCard(
                      title: 'Hackathons',
                      value: '${_dashboardStats['totalHackathons']}',
                      subtitle: '${_dashboardStats['ongoingHackathons']} ongoing',
                      icon: Icons.emoji_events,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF59E0B), Color(0xFFF97316)],
                      ),
                      isDark: widget.isDark,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 32),

          // Recent Activities
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Activities',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: widget.isDark ? Colors.white : Colors.grey.shade800,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: Color(0xFF6366F1),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _recentActivities.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final activity = _recentActivities[index];
              return ActivityCard(
                message: activity['message'],
                time: activity['time'],
                icon: activity['icon'],
                color: activity['color'],
                isDark: widget.isDark,
              );
            },
          ),
          const SizedBox(height: 32),

          // Quick Actions
          Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: widget.isDark ? Colors.white : Colors.grey.shade800,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: GradientCard(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3B82F6), Color(0xFF06B6D4)],
                  ),
                  onTap: () {},
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.person_add,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Add Student',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GradientCard(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF10B981), Color(0xFF06D6A0)],
                  ),
                  onTap: () {},
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.business_center,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Add Company',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 100), // Bottom padding for navigation
        ],
      ),
    );
  }
}