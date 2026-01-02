import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../data/mock_data.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Column(
                  children: [
                    // Hero Section
                    _buildHeroSection(),
                    const SizedBox(height: AppSpacing.xxl),
                    
                    // Login Cards
                    _buildLoginCards(context),
                    const SizedBox(height: AppSpacing.xxl),
                    
                    // Platform Stats
                    _buildPlatformStats(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(AppBorderRadius.full),
            boxShadow: AppShadows.xl,
          ),
          child: const Center(
            child: Text('🚀', style: TextStyle(fontSize: 40)),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          'Innovation Funding Platform',
          style: AppTextStyles.heading1.copyWith(fontSize: 36),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Where brilliant student ideas meet visionary investors.\nYour next unicorn could be one pitch away!',
          style: AppTextStyles.bodyLarge.copyWith(color: AppColors.gray600),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginCards(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 900;
        
        return Wrap(
          spacing: AppSpacing.lg,
          runSpacing: AppSpacing.lg,
          alignment: WrapAlignment.center,
          children: [
            _buildStudentCard(context, isWide),
            _buildCompanyCard(context, isWide),
            _buildAdminCard(context, isWide),
          ],
        );
      },
    );
  }

  Widget _buildStudentCard(BuildContext context, bool isWide) {
    return _LoginCard(
      width: isWide ? 350 : double.infinity,
      gradient: AppColors.studentGradient,
      icon: Icons.rocket_launch,
      title: 'Student',
      description: 'Submit your innovative ideas and get funding from top companies',
      features: const [
        'Submit unlimited pitches',
        'Track funding status',
        'Direct company chat',
        'Secure wallet system',
      ],
      users: MockData.students,
      userCount: '156+ Active Students',
      borderColor: AppColors.studentBlue,
      onUserSelected: (user) {
        Provider.of<AppProvider>(context, listen: false).login(user);
      },
    );
  }

  Widget _buildCompanyCard(BuildContext context, bool isWide) {
    return _LoginCard(
      width: isWide ? 350 : double.infinity,
      gradient: AppColors.companyGradient,
      icon: Icons.business,
      title: 'Company',
      description: 'Discover and invest in groundbreaking student innovations',
      features: const [
        'Browse startup pitches',
        'Shortlist & fund ideas',
        'Send digital agreements',
        'Portfolio management',
      ],
      users: MockData.companies,
      userCount: '12 Partner Companies',
      borderColor: AppColors.companyPurple,
      onUserSelected: (user) {
        Provider.of<AppProvider>(context, listen: false).login(user);
      },
    );
  }

  Widget _buildAdminCard(BuildContext context, bool isWide) {
    return _LoginCard(
      width: isWide ? 350 : double.infinity,
      gradient: AppColors.adminGradient,
      icon: Icons.shield,
      title: 'Admin',
      description: 'Monitor and manage the entire platform ecosystem',
      features: const [
        'User management (CRUD)',
        'Transaction monitoring',
        'Analytics & insights',
        'Fraud detection system',
      ],
      users: MockData.admins,
      userCount: null,
      borderColor: AppColors.adminNavy,
      onUserSelected: (user) {
        Provider.of<AppProvider>(context, listen: false).login(user);
      },
      showSystemStatus: true,
    );
  }

  Widget _buildPlatformStats() {
    final stats = MockData.getPlatformStats();
    
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppBorderRadius.xl),
        boxShadow: AppShadows.xl,
      ),
      child: Column(
        children: [
          Text(
            'Platform Highlights',
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.xl,
            runSpacing: AppSpacing.xl,
            alignment: WrapAlignment.center,
            children: [
              _StatItem(
                value: Helpers.formatCurrency(stats['totalFunding']),
                label: 'Total Funding',
                color: AppColors.studentBlue,
              ),
              _StatItem(
                value: stats['totalStudents'].toString(),
                label: 'Student Entrepreneurs',
                color: AppColors.companyPurple,
              ),
              _StatItem(
                value: stats['totalCompanies'].toString(),
                label: 'Partner Companies',
                color: AppColors.success,
              ),
              _StatItem(
                value: stats['totalPitches'].toString(),
                label: 'Active Pitches',
                color: AppColors.warning,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LoginCard extends StatelessWidget {
  final double width;
  final Gradient gradient;
  final IconData icon;
  final String title;
  final String description;
  final List<String> features;
  final List users;
  final String? userCount;
  final Color borderColor;
  final Function(dynamic) onUserSelected;
  final bool showSystemStatus;

  const _LoginCard({
    required this.width,
    required this.gradient,
    required this.icon,
    required this.title,
    required this.description,
    required this.features,
    required this.users,
    this.userCount,
    required this.borderColor,
    required this.onUserSelected,
    this.showSystemStatus = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppBorderRadius.xl),
        border: Border.all(color: Colors.transparent, width: 2),
        boxShadow: AppShadows.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Icon
          Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(AppBorderRadius.full),
                boxShadow: AppShadows.medium,
              ),
              child: Icon(icon, size: 40, color: Colors.white),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          
          // Title & Description
          Text(title, style: AppTextStyles.heading3, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.sm),
          Text(
            description,
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.gray600),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          
          // Features
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: borderColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppBorderRadius.md),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: features.map((feature) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: borderColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        feature,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.gray700,
                        ),
                      ),
                    ),
                  ],
                ),
              )).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          
          // User Buttons
          ...users.map((user) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: ElevatedButton(
              onPressed: () => onUserSelected(user),
              style: ElevatedButton.styleFrom(
                backgroundColor: borderColor,
                padding: const EdgeInsets.all(AppSpacing.md),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppBorderRadius.md),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.institutionName ?? user.companyName ?? 'Platform Administrator',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          )),
          
          // System Status (Admin only)
          if (showSystemStatus) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFD1FAE5), Color(0xFFA7F3D0)],
                ),
                borderRadius: BorderRadius.circular(AppBorderRadius.md),
                border: Border.all(color: AppColors.success.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.success,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      const Text(
                        'All Systems Operational',
                        style: TextStyle(
                          color: AppColors.gray700,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: _SystemStat(label: 'Uptime', value: '99.9%'),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _SystemStat(label: 'Active', value: '248'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          
          // User Count
          if (userCount != null) ...[
            const SizedBox(height: AppSpacing.md),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),
            Text(
              userCount!,
              style: AppTextStyles.caption.copyWith(color: AppColors.gray500),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StatItem({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.heading2.copyWith(color: color),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.gray600),
        ),
      ],
    );
  }
}

class _SystemStat extends StatelessWidget {
  final String label;
  final String value;

  const _SystemStat({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(AppBorderRadius.sm),
        border: Border.all(color: AppColors.gray200),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.gray500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.gray900,
            ),
          ),
        ],
      ),
    );
  }
}
