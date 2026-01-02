import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../../controllers/applicants_controller.dart';
import '../../../controllers/chat_controller.dart';
import '../../../theme/app_theme.dart';
import '../../../models/applicant.dart';
import '../../widgets/top_app_bar.dart';
import '../../widgets/status_chip.dart';
import '../../widgets/gradient_button.dart';
import '../chat/chat_detail_screen.dart'; // Required for Chat link
import '../interview_schedule_form.dart'; // Required for Schedule link

class ApplicantProfileScreen extends StatelessWidget {
  final String applicantId;

  const ApplicantProfileScreen({super.key, required this.applicantId});

  // Helper to open the Chat screen
  void _openChat(BuildContext context, Applicant applicant) {
    final chatController = Provider.of<ChatController>(context, listen: false);
    var session = chatController.getSessionByApplicantId(applicant.id);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatDetailScreen(
          sessionId: session?.id ?? 'temp_new_session',
          applicantName: applicant.name,
        ),
      ),
    );
  }

  // Helper to open the Schedule Interview Form
  void _openSchedule(BuildContext context, Applicant applicant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => InterviewScheduleForm(
          applicantId: applicant.id,
          applicantName: applicant.name,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final applicantsController = Provider.of<ApplicantsController>(context);
    final applicant = applicantsController.getApplicantById(applicantId);
    final theme = Theme.of(context);

    if (applicant == null) {
      return const Scaffold(
        appBar: TopAppBar(title: 'Applicant Not Found', centerTitle: true, backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,),
        body: Center(child: Text('Applicant not found')),
      );
    }

    return Scaffold(
      appBar: TopAppBar(
        title: 'Profile: ${applicant.name}',
        onBackPressed: () => Navigator.pop(context),
        centerTitle: true, backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white, // Ensured center title
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. CONSOLIDATED PROFILE SUMMARY CARD ---
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Avatar/Initials (Styled with Gradient)
                        Container(
                          width: 65,
                          height: 65,
                          decoration: BoxDecoration(
                            gradient: AppTheme.purpleTealGradient,
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Center(
                            child: Text(
                              applicant.name.substring(0, 1).toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Name and Application Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                applicant.name,
                                style: theme.textTheme.headlineMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                applicant.appliedFor,
                                style: theme.textTheme.titleMedium!.copyWith(
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              StatusChip.fromApplicantStatus(applicant.status),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Quick Contact & CGPA
                    _InfoRow(
                      icon: LucideIcons.school,
                      label: 'Institution',
                      value: applicant.college,
                    ),
                    _InfoRow(
                      icon: LucideIcons.award,
                      label: 'CGPA',
                      value: applicant.cgpa.toString(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // --- 2. ACTION BUTTONS ---
            _buildActionButtons(context, applicant),

            const SizedBox(height: 32),

            // --- 3. ACADEMIC & CONTACT DETAILS ---
            _buildSectionHeader('Academic & Personal Details'),

            _buildDetailCard(
              context,
              children: [
                _InfoRow(
                  icon: LucideIcons.graduationCap,
                  label: 'Degree',
                  value: applicant.degree,
                ),
                _InfoRow(
                  icon: LucideIcons.bookOpen,
                  label: 'Branch',
                  value: applicant.branch,
                ),
                _InfoRow(
                  icon: LucideIcons.calendar,
                  label: 'Graduation Year',
                  value: applicant.year,
                ),
                const Divider(),
                _InfoRow(
                  icon: LucideIcons.mail,
                  label: 'Email',
                  value: applicant.email,
                ),
                _InfoRow(
                  icon: LucideIcons.phone,
                  label: 'Phone',
                  value: applicant.phone,
                ),
                _InfoRow(
                  icon: LucideIcons.mapPin,
                  label: 'Address',
                  value: applicant.address,
                ),
              ],
            ),

            // --- 4. SKILLS & PORTFOLIO ---
            const SizedBox(height: 32),
            _buildSectionHeader('Skills & Portfolio'),

            _buildSkillsWrap(applicant.skills),

            if (applicant.certifications.isNotEmpty)
              _buildCertificationList(context, applicant.certifications),

            if (applicant.experience.isNotEmpty)
              _buildExperienceList(context, applicant.experience),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // --- BUILD HELPERS ---

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppTheme.primaryColor,
        ),
      ),
    );
  }

  Widget _buildDetailCard(
    BuildContext context, {
    required List<Widget> children,
  }) {
    return Card(
      elevation: 1,
      color: Theme.of(context).cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: children),
      ),
    );
  }
 
  Widget _buildActionButtons(BuildContext context, Applicant applicant) {
    return Column(
      children: [
        GradientButton(
          text: 'Download Resume',
          onPressed: () {},
          width: double.infinity,
          gradient: AppTheme.tealBlueGradient, colors: [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _openSchedule(context, applicant),
                icon: const Icon(LucideIcons.calendar),
                label: const Text('Schedule Interview'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  side: const BorderSide(
                    color: AppTheme.primaryColor,
                    width: 1.5,
                  ),
                  foregroundColor: AppTheme.primaryColor,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _openChat(context, applicant),
                icon: const Icon(LucideIcons.messageSquare),
                label: const Text('Start Chat'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  side: const BorderSide(
                    color: AppTheme.secondaryColor,
                    width: 1.5,
                  ),
                  foregroundColor: AppTheme.secondaryColor,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSkillsWrap(List<String> skills) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: skills
            .map(
              (skill) => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  border: Border.all(color: AppTheme.primaryColor),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  skill,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildCertificationList(
    BuildContext context,
    List<Certification> certifications,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Certifications',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        ...certifications.map(
          (cert) => Card(
            color: Theme.of(context).cardColor,
            child: ListTile(
              leading: Icon(LucideIcons.award, color: AppTheme.secondaryColor),
              title: Text(cert.name),
              subtitle: Text(
                '${cert.issuer} (${cert.year})',
                style: TextStyle(color: AppTheme.mutedForeground),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildExperienceList(
    BuildContext context,
    List<Experience> experience,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Experience',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        ...experience.map(
          (exp) => Card(
            color: Theme.of(context).cardColor,
            child: ListTile(
              leading: Icon(
                LucideIcons.briefcase,
                color: AppTheme.primaryColor,
              ),
              title: Text('${exp.role} at ${exp.company}'),
              subtitle: Text(
                exp.duration,
                style: TextStyle(color: AppTheme.mutedForeground),
              ),
              trailing: const Icon(LucideIcons.arrowRight),
              onTap: () {
                // Action to show full description
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppTheme.mutedForeground),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.mutedForeground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
