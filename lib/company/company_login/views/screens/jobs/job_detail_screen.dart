import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

// Assuming these imports are correct based on your project structure
import '../../../controllers/jobs_controller.dart';
import '../../../theme/app_theme.dart';
import '../../widgets/top_app_bar.dart';
import '../../widgets/status_chip.dart';
import '../../widgets/gradient_button.dart';
// import 'job_posting_screen.dart';
import '../../../models/job.dart'; 
// --- NEW CONTAINER CLASS FOR THE BOTTOM SHEET CONTENT ---
class _JobDetailSheetContent extends StatelessWidget {
  final Job job;

  const _JobDetailSheetContent({super.key, required this.job});

  // Helper to format salary consistently with richer comma separators
  String _formatSalary(String salary) {
    try {
      final value = int.parse(salary);
      return NumberFormat('#,##,###').format(value);
    } catch (e) {
      return salary; // fallback if parsing fails
    }
  }

  // --- Theme Colors for Sheet (Solid, Light Header) ---
  static const Color _sheetHeaderColor = Color(0xFFF0F4FF); // Very light blue/indigo background
  static const Color _sheetHeaderTextColor = AppTheme.primaryColor;

  @override
  Widget build(BuildContext context) {
    // Note: Since this widget is now independent, it needs its own AppBar-like structure
    // or relies on the sheet context for closure.

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Custom Top Bar for Sheet (Title, Close Button, Actions) ---
          // Added a rounded top corner indicator
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.mutedForeground.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 40), // Placeholder to center title
                Text(
                  'Job Details',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 28, 3, 3),
                  ),
                ),
                IconButton(
                  icon: Icon(LucideIcons.x, color: AppTheme.mutedForeground),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          
          // --- HEADER SECTION (SOLID LIGHT COLOR BACKGROUND) ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 36), 
            // 🔥 CHANGED: Using solid color instead of gradient
            decoration: const BoxDecoration(color: _sheetHeaderColor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StatusChip( // Uses job.status
                  text: job.status.toString().split('.').last.toUpperCase(),
                  // Changed color to contrast better on light header
                  color: _sheetHeaderTextColor, fontSize: 10, backgroundColor: Colors.transparent,
                        borderColor: Colors.white, 
                ),
                const SizedBox(height: 16),
                Text(
                  job.title,
                  style: const TextStyle(
                    color: AppTheme.primaryColor, // Using primary color for text
                    fontSize: 32, 
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Salary Range 
                Text(
                  '₹${_formatSalary(job.minSalary)} - ₹${_formatSalary(job.maxSalary)} per annum',
                  style: const TextStyle(
                    fontSize: 18,
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                
                // Location and Experience
                Row(
                  children: [
                    Icon(
                      LucideIcons.mapPin,
                      size: 18,
                      color: _sheetHeaderTextColor.withOpacity(0.7),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      job.workType,
                      style: TextStyle(
                        color: _sheetHeaderTextColor.withOpacity(0.7),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Icon(
                      LucideIcons.briefcase,
                      size: 18,
                      color: _sheetHeaderTextColor.withOpacity(0.7),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      job.experienceLevel.split('(').first.trim(),
                      style: TextStyle(
                        color: _sheetHeaderTextColor.withOpacity(0.7),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // --- END HEADER ---

          // --- 1. STATS CARDS (Matching Hackathon Grid Structure) ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: _GridCard(
                    icon: LucideIcons.users,
                    title: 'Applicants',
                    value: job.applicants.toString(),
                    color: const Color(0xFFFF9900), 
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _GridCard(
                    icon: LucideIcons.calendar,
                    title: 'Duration (Days)',
                    value: job.duration.toString(),
                    color: const Color(0xFF3B82F6), 
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _GridCard(
                    icon: LucideIcons.eye,
                    title: 'Total Views',
                    value: '450', // Mock data for views
                    color: const Color(0xFF6366F1), 
                  ),
                ),
              ],
            ),
          ),
          // --- END STATS CARDS ---

          // --- CONTENT SECTION ---
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 40), 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 2. Eligibility Criteria
                Text(
                  'Eligibility Details',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 28, 3, 3),), 
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.primaryColor.withOpacity(0.2)),
                  ),
                  child: Column(
                    children: [
                      _InfoRow(icon: LucideIcons.school, label: 'College', value: job.college, iconColor: AppTheme.secondaryColor),
                      const SizedBox(height: 10),
                      _InfoRow(icon: LucideIcons.bookOpen, label: 'Branch', value: job.branch, iconColor: AppTheme.secondaryColor),
                      const SizedBox(height: 10),
                      _InfoRow(icon: LucideIcons.calendar, label: 'Year', value: job.year, iconColor: AppTheme.secondaryColor),
                      const SizedBox(height: 10),
                      _InfoRow(icon: LucideIcons.award, label: 'Min. CGPA', value: job.cgpa.toString(), iconColor: AppTheme.secondaryColor),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // 3. Description
                Text(
                  'Description',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 28, 3, 3),), 
                ),
                const SizedBox(height: 12),
                Text(
                  job.description,
                  // 🔥 EDITED: Changed mutedForeground to darkForeground
                  style: TextStyle(
                    fontSize: 15,
                    color: const Color.fromARGB(255, 28, 3, 3),
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 32),

                // 4. Skills Required
                Text(
                  'Skills & Technologies',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 28, 3, 3),), 
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: job.skills.map((skill) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        skill,
                        style: TextStyle( 
                          fontSize: 14,
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 48),

                // 5. Action Buttons (Inside the sheet)
                GradientButton(
                  text: 'View & Manage Applicants (${job.applicants})',
                  onPressed: () {
                    // Close the sheet and navigate
                    Navigator.pop(context);
                    // TODO: Implement navigation to applicants management screen
                  },
                  width: double.infinity, colors: [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    // TODO: Implement share functionality
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 56),
                    side: BorderSide(color: AppTheme.primaryColor), 
                    foregroundColor: AppTheme.primaryColor,
                  ),
                  child: const Text('Share Job Posting'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------
// --- MAIN JOB DETAIL SCREEN (LAUNCHES BOTTOM SHEET) ---
// ---------------------------------------------

class JobDetailScreen extends StatelessWidget {
  final String jobId;

  const JobDetailScreen({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    final jobsController = Provider.of<JobsController>(context);
    final job = jobsController.getJobById(jobId);

    if (job == null) {
      return Scaffold(
        appBar: const TopAppBar(centerTitle: true, title: 'Job Not Found', backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white, ),
        body: const Center(child: Text('Job not found')),
      );
    }
    
    // Immediately show the bottom sheet when this "screen" is navigated to
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true, 
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (context) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
            child: FractionallySizedBox(
              heightFactor: 0.9, // Takes up 90% of the screen height
              child: _JobDetailSheetContent(job: job),
            ),
          );
        },
      ).whenComplete(() {
        // When the bottom sheet is closed (by drag or button press), pop the JobDetailScreen route
        // This ensures a clean backstack.
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      });
    });

    // We return a placeholder Scaffold since the actual details are in the sheet.
    // This allows the sheet to be launched over the previous screen's content.
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: TopAppBar(
        title: 'Loading Details...',
        onBackPressed: () => Navigator.pop(context), backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: const Center(child: CircularProgressIndicator()),
    );
  }
}

// ---------------------------------------------
// --- HELPER WIDGETS ---
// ---------------------------------------------

class _GridCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _GridCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    // Styled to match the prize pool / team size cards in the reference image
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor = AppTheme.primaryColor, 
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: iconColor),
        const SizedBox(width: 12),
        SizedBox(
          width: 100, 
          child: Text(
            '$label:',
            // 🔥 EDITED: Changed mutedForeground to darkForeground for black text
            style: TextStyle(
              fontSize: 14,
              color: const Color.fromARGB(255, 28, 3, 3),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: const Color.fromARGB(255, 28, 3, 3), 
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
