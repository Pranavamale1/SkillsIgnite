import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../models/pitch_model.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/pitch_card.dart';
import '../../widgets/status_badge.dart';
import 'create_pitch_screen.dart';
import 'student_wallet_screen.dart';
import '../company/pitch_detail_screen.dart'; // Pitch Detail screen ko import kiya

class StudentDashboardScreen extends StatefulWidget {
  const StudentDashboardScreen({super.key});

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  int _selectedIndex = 0;

  // Student Dashboard ke liye bottom navigation
  // Aap isse `_buildBody` ke saath use kar sakte hain
  final List<Widget> _studentPages = [
    const _StudentHomeTab(), // Naya Tab 0
    const StudentWalletScreen(), // Naya Tab 1
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body:
          _studentPages[_selectedIndex], // Body ko selected index se update kiya
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Wallet',
          ),
        ],
        selectedItemColor: AppColors.studentBlue,
      ),

      floatingActionButton:
          _selectedIndex ==
                  0 // Sirf Dashboard tab par dikhega
              ? FloatingActionButton.extended(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CreatePitchScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Create Pitch'),
                backgroundColor: AppColors.studentBlue,
              )
              : null,
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Row(
        children: [
          Text('🎓', style: TextStyle(fontSize: 24)),
          SizedBox(width: AppSpacing.sm),
          Text('Student Portal'),
        ],
      ),
      // back button ko hide karne ke liye
      automaticallyImplyLeading: false,
      actions: [
        // Notifications
        Consumer<AppProvider>(
          builder: (context, provider, child) {
            final unreadCount = provider.unreadNotificationsCount;
            return Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.notifications_outlined),
                  onPressed: () {
                    // TODO: Notification panel dikhayein
                  },
                ),
                if (unreadCount > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        unreadCount > 9 ? '9+' : unreadCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        // Profile
        PopupMenuButton(
          icon: const Icon(Icons.account_circle),
          itemBuilder:
              (context) => [
                const PopupMenuItem(value: 'profile', child: Text('Profile')),
                const PopupMenuItem(value: 'settings', child: Text('Settings')),
                const PopupMenuItem(
                  value: 'logout',
                  child: Text('Logout (Back to App)'),
                ),
              ],
          onSelected: (value) {
            if (value == 'logout') {
              // Provider ko dispose karega
              Provider.of<AppProvider>(context, listen: false).logout();
              // Module se piche original app mein chala jayega
              Navigator.pop(context);
            }
          },
        ),
        const SizedBox(width: AppSpacing.sm),
      ],
    );
  }
}

// Student Dashboard ka main content (Tab 0)
class _StudentHomeTab extends StatelessWidget {
  const _StudentHomeTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        // Check agar user null hai (logout ke time)
        if (provider.currentUser == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final user = provider.currentUser!;
        final userPitches = provider.userPitches;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              _buildWelcomeSection(user.name),
              const SizedBox(height: AppSpacing.xl),

              // Quick Stats
              _buildQuickStats(provider),
              const SizedBox(height: AppSpacing.xl),

              // My Pitches
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('My Pitches', style: AppTextStyles.heading3),
                  if (userPitches.isEmpty)
                    TextButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CreatePitchScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Create First Pitch'),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),

              if (userPitches.isEmpty)
                _buildEmptyState(context)
              else
                _buildPitchList(userPitches),
            ],
          ),
        );
      },
    );
  }

  Widget _buildWelcomeSection(String name) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: AppColors.studentGradient,
        borderRadius: BorderRadius.circular(AppBorderRadius.lg),
        boxShadow: AppShadows.medium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome back, $name! 👋',
            style: AppTextStyles.heading3.copyWith(color: Colors.white),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Ready to pitch your next big idea?',
            style: AppTextStyles.body.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(AppProvider provider) {
    final userPitches = provider.userPitches;
    final pendingCount =
        userPitches.where((p) => p.status == PitchStatus.pending).length;
    final fundedCount =
        userPitches.where((p) => p.status == PitchStatus.funded).length;

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.description,
            label: 'Total Pitches',
            value: userPitches.length.toString(),
            color: AppColors.studentBlue,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _StatCard(
            icon: Icons.hourglass_empty,
            label: 'Pending',
            value: pendingCount.toString(),
            color: AppColors.warning,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _StatCard(
            icon: Icons.check_circle,
            label: 'Funded',
            value: fundedCount.toString(),
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _StatCard(
            icon: Icons.account_balance_wallet,
            label: 'Wallet',
            value: Helpers.formatCurrency(provider.currentUser!.walletBalance),
            color: AppColors.companyPurple,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          children: [
            Icon(Icons.lightbulb_outline, size: 80, color: AppColors.gray400),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'No pitches yet',
              style: AppTextStyles.heading4.copyWith(color: AppColors.gray600),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Create your first pitch to get started!',
              style: AppTextStyles.body.copyWith(color: AppColors.gray500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CreatePitchScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Create First Pitch'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPitchList(List<Pitch> pitches) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: pitches.length,
      separatorBuilder:
          (context, index) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        final pitch = pitches[index];
        return PitchCard(
          pitch: pitch,
          onTap: () {
            // Student ko apni pitch details dikhane ke liye
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PitchDetailScreen(pitch: pitch),
              ),
            );
          },
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppBorderRadius.md),
        boxShadow: AppShadows.small,
        border: Border.all(color: AppColors.gray200),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: AppSpacing.sm),
          Text(value, style: AppTextStyles.heading3.copyWith(color: color)),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
