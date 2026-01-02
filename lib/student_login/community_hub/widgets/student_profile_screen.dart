import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/user_profile_model.dart';
import '../services/firebase_service.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'edit_profile_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// --- Global UI Constants for Rich Look ---
const Color _primaryBlue = Color(0xFF163968); // New AppBar color
const Color _shadowColor = Color(0xFF163968); // Dark blue for rich shadow
const double _blurRadius = 20.0;

class StatItem {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  StatItem(this.label, this.value, this.icon, this.color);
}

// NOTE: UserProfileModel se Achievement, Activity, aur Skill classes ko import karein.

class StudentProfileScreen extends StatefulWidget {
  final String userId;
  final bool isCompanyView; // NAYA PARAMETER
  const StudentProfileScreen({
    super.key,
    required this.userId,
    this.isCompanyView = false, // Default: Student view
  });

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  final FirebaseService _firebaseService = FirebaseService();
  late Future<UserProfile> _userProfileFuture;
  bool _isCurrentUser = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _isCurrentUser = _firebaseService.currentUserId == widget.userId;
  }

  void _loadProfile() {
    _userProfileFuture = _firebaseService.getUserProfile(widget.userId);
  }

  void _navigateToEditScreen(UserProfile userProfile) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(userProfile: userProfile),
      ),
    );

    if (result == true && mounted) {
      setState(() {
        _loadProfile();
      });
    }
  }

  double _calculateProfileProgress(UserProfile user) {
    int totalFields = 6;
    int completed = 0;
    if ((user.fullName).isNotEmpty && user.fullName != 'New User') completed++;
    if ((user.branch).isNotEmpty && user.branch != 'Branch') completed++;
    if ((user.year).isNotEmpty && user.year != '1st Year') completed++;
    if ((user.collegeName).isNotEmpty && user.collegeName != 'My College')
      completed++;
    if ((user.skills).isNotEmpty) completed++;
    if ((user.profilePicUrl != null && user.profilePicUrl!.isNotEmpty))
      completed++;
    return completed / totalFields;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      appBar: AppBar(
        backgroundColor: _primaryBlue,
        title: const Text(
          'Student Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (_isCurrentUser && !widget.isCompanyView)
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.white, size: 20),
              onPressed: () async {
                final user = await _userProfileFuture;
                _navigateToEditScreen(user);
              },
              tooltip: 'Edit Profile',
            ),
        ],
      ),
      body: FutureBuilder<UserProfile>(
        future: _userProfileFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Text("Error: ${snapshot.error ?? 'Profile not found'}"),
            );
          }

          final userProfile = snapshot.data!;
          final profileProgress = _calculateProfileProgress(userProfile);

          final stats = [
            StatItem(
              'Study Hours',
              userProfile.stats['studyHours'] ?? '0',
              Icons.school,
              Colors.blue.shade600,
            ),
            StatItem(
              'Tests Taken',
              userProfile.stats['testsTaken'] ?? '0',
              Icons.emoji_events,
              Colors.green.shade600,
            ),
            StatItem(
              'Rank',
              userProfile.stats['rank'] ?? 'N/A',
              Icons.trending_up,
              Colors.purple.shade600,
            ),
            StatItem(
              'Connections',
              userProfile.stats['connections'] ?? '0',
              Icons.work,
              Colors.orange.shade600,
            ),
          ];

          return SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(context, userProfile, stats, profileProgress),
                _buildSkills(context, userProfile.skills),
                _buildAchievements(context, userProfile.achievements),
                _buildRecentActivity(context, userProfile.recentActivity),

                // --- DYNAMIC ACTION BUTTONS ---
                if (widget.isCompanyView) // Case 1: Company viewing student
                  _buildCompanyActions(context, userProfile)
                else if (_isCurrentUser) // Case 2: Student viewing own profile
                  _buildStudentActions(context, userProfile)
                else // Case 3: Student viewing another student (No special buttons)
                  const SizedBox(height: 30),

                // --- END DYNAMIC ACTION BUTTONS ---
                const SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }

  // --- Company Action Buttons (Message & Offer) ---
  Widget _buildCompanyActions(BuildContext context, UserProfile userProfile) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        children: [
          // 1. Message Student
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Starting chat with ${userProfile.fullName}'),
                  ),
                );
                // TODO: Navigate to Chat Screen
              },
              icon: const Icon(LucideIcons.messageCircle, size: 20),
              label: const Text('Message Student'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // 2. Give Offer Letter
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Sending offer letter draft to ${userProfile.fullName}',
                    ),
                  ),
                );
                // TODO: Navigate to Offer Letter Generation Screen
              },
              icon: const Icon(LucideIcons.fileText, size: 20),
              label: const Text('Give Offer Letter'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Student's Own Actions (Edit/Share) ---
  Widget _buildStudentActions(BuildContext context, UserProfile userProfile) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () => _navigateToEditScreen(userProfile),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: () {
                /* TODO: Share Profile */
              },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Share Profile',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    UserProfile user,
    List<StatItem> stats,
    double profilePercent,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: _shadowColor.withOpacity(0.3),
            blurRadius: _blurRadius,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: Colors.blue.shade100,
                    backgroundImage:
                        (user.profilePicUrl != null &&
                                user.profilePicUrl!.isNotEmpty)
                            ? NetworkImage(user.profilePicUrl!)
                            : null,
                    child:
                        (user.profilePicUrl == null ||
                                user.profilePicUrl!.isEmpty)
                            ? Text(
                              user.getInitials(),
                              style: const TextStyle(
                                color: _primaryBlue,
                                fontSize: 32,
                                fontWeight: FontWeight.w700,
                              ),
                            )
                            : null,
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.fullName,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${user.branch} • ${user.year}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          user.collegeName,
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Edit icon is now only in AppBar if current user
                ],
              ),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Profile Complete: ${(profilePercent * 100).round()}%',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: _primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: profilePercent,
                      minHeight: 9,
                      backgroundColor: Colors.blue.shade50,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        profilePercent >= 1.0 ? Colors.green : _primaryBlue,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 5.0, // Replaced _elevation / 2
                shadowColor: _shadowColor.withOpacity(0.2),
                margin: EdgeInsets.zero,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:
                        stats.map((stat) {
                          return Expanded(
                            child: Column(
                              children: [
                                Icon(stat.icon, color: stat.color, size: 20),
                                const SizedBox(height: 3),
                                Text(
                                  stat.value,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black87,
                                  ),
                                ),
                                Text(
                                  stat.label,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey[600],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkills(BuildContext context, List<Skill> skills) {
    if (skills.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: _shadowColor.withOpacity(0.15),
              blurRadius: _blurRadius,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Skills',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'View All',
                    style: TextStyle(color: _primaryBlue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...skills.map(
              (skill) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          skill.name,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '${skill.level}%',
                          style: TextStyle(color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: skill.level / 100,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.blue.shade500,
                        ),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievements(
    BuildContext context,
    List<Achievement> achievements,
  ) {
    if (achievements.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: _shadowColor.withOpacity(0.15),
              blurRadius: _blurRadius,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Achievements',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'View All',
                    style: TextStyle(color: _primaryBlue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
              ),
              itemCount: achievements.length,
              itemBuilder: (context, index) {
                final achievement = achievements[index];
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade50, Colors.purple.shade50],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.shade100),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        achievement.emoji,
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        achievement.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        achievement.description,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity(
    BuildContext context,
    List<Activity> recentActivity,
  ) {
    if (recentActivity.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Activity',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View All',
                    style: TextStyle(color: Colors.blue.shade600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...recentActivity.map((activity) => _buildActivityItem(activity)),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(Activity activity) {
    IconData icon;
    Color bgColor;
    Color iconColor;

    switch (activity.type) {
      case 'test':
        icon = Icons.emoji_events;
        bgColor = Colors.green.shade100;
        iconColor = Colors.green.shade600;
        break;
      case 'resume':
        icon = Icons.work;
        bgColor = Colors.blue.shade100;
        iconColor = Colors.blue.shade600;
        break;
      case 'network':
        icon = Icons.star;
        bgColor = Colors.purple.shade100;
        iconColor = Colors.purple.shade600;
        break;
      default:
        icon = Icons.check_circle;
        bgColor = Colors.grey.shade100;
        iconColor = Colors.grey.shade600;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.activity,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 12,
                      color: Colors.grey.shade500,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      timeago.format(activity.date.toDate()),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey.shade400),
        ],
      ),
    );
  }
}
