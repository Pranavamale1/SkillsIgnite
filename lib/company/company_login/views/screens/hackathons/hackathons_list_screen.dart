// ignore_for_file: unreachable_switch_default, unused_element, deprecated_member_use
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:educourse/company/company_login/views/screens/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:share_plus/share_plus.dart';

import '../../../theme/app_theme.dart';
import '../../widgets/top_app_bar.dart';
import '../../widgets/status_chip.dart';
import 'hackathon_detail_screen.dart';
import 'hackathon_creation_screen.dart';
import 'package:educourse/company/company_login/models/hackathon.dart';

// Reverting to StatelessWidget as TabBar/TabController is removed
class HackathonsListScreen extends StatelessWidget {
  const HackathonsListScreen({super.key});

  // Helper method to build the StreamBuilder part
  Widget _buildHackathonList(Stream<QuerySnapshot> stream) {
    return StreamBuilder<QuerySnapshot>(
      stream: stream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Text('Error loading hackathons: ${snapshot.error}'),
          );
        }

        final List<DocumentSnapshot> documents = snapshot.data?.docs ?? [];

        if (documents.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  LucideIcons.trophy,
                  size: 64,
                  color: AppTheme.mutedForeground,
                ),
                const SizedBox(height: 16),
                Text(
                  'No hackathons yet',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppTheme.mutedForeground,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: documents.length,
          itemBuilder: (context, index) {
            final doc = documents[index];
            final hackathon = Hackathon.fromFirestore(doc);
            return _HackathonCard(hackathon: hackathon);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Stream<QuerySnapshot> hackathonsStream =
        FirebaseFirestore.instance.collection('hackathons').snapshots();

    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        title: const Text(
          'Hackathon ',
          style: TextStyle(
            color: Color.fromARGB(255, 251, 250, 250),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF163968),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color.fromARGB(255, 249, 248, 248),
          ),
          //  onPressed: () => Navigator.pop(context),
          onPressed: () {
            // Navigator.pushNamedAndRemoveUntil(
            //   context,
            //   '/innovationHub',
            //   (route) => false,
            // );
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => DashboardScreen()),
              (route) => false,
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.refresh,
              color: Color.fromARGB(255, 251, 250, 250),
            ),
            onPressed: () {
              // Placeholder for actual refresh logic
            },
          ),
        ],
        // --- Segment Buttons (Fixed Row) restored here ---
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48.0),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Hardcoded selected state for 'All Events'
                _SegmentButton(
                  label: 'All Events',
                  isSelected: true,
                  onPressed: () {
                    /* Future filter logic here */
                  },
                ),
                const SizedBox(width: 8),
                // Hardcoded unselected state for 'Enrolled'
                // _SegmentButton(
                //   label: 'Enrolled',
                //   isSelected: false,
                //   onPressed: () { /* Future filter logic here */ },
                // ),
              ],
            ),
          ),
        ),
      ),
      // --- BODY: Use the helper method for the list view ---
      body: _buildHackathonList(hackathonsStream),

      floatingActionButton: FloatingActionButton.extended(
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const HackathonCreationScreen(),
              ),
            ),
        icon: const Icon(Icons.add),
        label: const Text('Create Event'),
        backgroundColor: Color(0xFF163968),
        foregroundColor: Colors.white,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

// --- REFRACTORED _HackathonCard (remains the same) ---
class _HackathonCard extends StatelessWidget {
  final Hackathon hackathon;
  const _HackathonCard({required this.hackathon});

  Color _getSkillColor(String skill) {
    String lowerSkill = skill.toLowerCase();
    if (lowerSkill.contains('beginner')) return Colors.green[600]!;
    if (lowerSkill.contains('advanced')) return Colors.red[600]!;
    return Colors.orange[600]!;
  }

  String _formatDateRange(DateTime start, DateTime end) {
    return '${start.day}/${start.month.toString().padLeft(2, '0')} - ${end.day}/${end.month.toString().padLeft(2, '0')}';
  }

  String _getSafePrize() {
    final prize = hackathon.prizes.first;
    if (prize.isEmpty || prize == 'N/A') return 'Cash prize';
    return prize;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isOnline = hackathon.mode.toLowerCase().contains('online');
    final skillLevel =
        hackathon.skills.isNotEmpty ? hackathon.skills.first : 'BEGINNER';

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 8, // Increased shadow for visual pop
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (_) => HackathonDetailScreen(hackathonId: hackathon.id),
                ),
              ),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Row 1: Icon, Title, Options ---
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        LucideIcons.code,
                        color: AppTheme.primaryColor,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            hackathon.title,
                            style: theme.textTheme.titleMedium!.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            'by Admin User',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.more_vert,
                      color: AppTheme.mutedForeground,
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // --- Prize / Chips Row (Overflow Fixed) ---
                Row(
                  children: [
                    Text(
                      _getSafePrize(),
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          _CustomChip(
                            label: isOnline ? 'ONLINE' : 'OFFLINE',
                            color: isOnline ? Colors.blue : Colors.red,
                          ),
                          _CustomChip(
                            label: skillLevel.toUpperCase(),
                            color: _getSkillColor(skillLevel),
                          ),
                          _CustomChip(
                            label: '\$1500 Prize',
                            color: AppTheme.primaryColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const Divider(height: 16),

                // --- Footer Row: Dates, Location, Registered Count ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          LucideIcons.calendar,
                          size: 16,
                          color: AppTheme.mutedForeground,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatDateRange(
                            hackathon.timeline.regStart,
                            hackathon.timeline.regEnd,
                          ),
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.mutedForeground,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          LucideIcons.mapPin,
                          size: 16,
                          color: AppTheme.mutedForeground,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isOnline ? 'online' : 'offline',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.mutedForeground,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '0/${hackathon.teamSize * 10} registered',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Helper Chip to simplify the repetitive styling for prize/mode/skill
class _CustomChip extends StatelessWidget {
  final String label;
  final Color color;

  const _CustomChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Chip(
      visualDensity: VisualDensity.compact,
      labelPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: color.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: color.withOpacity(0.3), width: 1),
      ),
    );
  }
}

// --- Helper for Segment Buttons ---
class _SegmentButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onPressed; // Added onPressed handler

  const _SegmentButton({
    required this.label,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // Using a Material button or InkWell to achieve the visual effect with interactivity
    return InkWell(
      onTap: onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF163968) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                isSelected
                    ? AppTheme.primaryColor
                    : AppTheme.mutedForeground.withOpacity(0.5),
            width:
                isSelected
                    ? 0
                    : 1, // Remove border when selected, rely on color fill
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppTheme.mutedForeground,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
