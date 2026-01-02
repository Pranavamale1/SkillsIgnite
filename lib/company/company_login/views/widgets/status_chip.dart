import 'package:flutter/material.dart';
import '../../models/applicant.dart';
import '../../models/job.dart';
import '../../theme/app_theme.dart';

class StatusChip extends StatelessWidget {
  final String text;
  final Color? color;

  const StatusChip({super.key, required this.text, this.color, required int fontSize, required Color backgroundColor, required Color borderColor});

  factory StatusChip.fromJobStatus(JobStatus status) {
    Color color;
    String text;

    switch (status) {
      case JobStatus.active:
        color = const Color(0xFF4CAF50);
        text = 'Active';
        break;
      case JobStatus.closed:
        color = const Color(0xFFEF5350);
        text = 'Closed';
        break;
      case JobStatus.draft:
        color = AppTheme.mutedForeground;
        text = 'Draft';
        break;
    }

    return StatusChip(text: text, color: color, fontSize: 10,backgroundColor: Colors.transparent,
                        borderColor: Colors.white,);
  }

  factory StatusChip.fromApplicantStatus(ApplicantStatus status) {
    Color color;

    switch (status) {
      case ApplicantStatus.underReview:
        color = const Color(0xFFFFA726); // Amber
        break;
      case ApplicantStatus.shortlisted:
        color = const Color(0xFF4CAF50); // Green
        break;
      case ApplicantStatus.interviewScheduled:
        color = AppTheme.secondaryColor; // Teal
        break;
      case ApplicantStatus.rejected:
        color = const Color(0xFFEF5350); // Red
        break;
      case ApplicantStatus.hired:
        color = AppTheme.primaryColor; // Primary Purple
        break;
    }

    return StatusChip(text: status.displayName, color: color, fontSize: 10, backgroundColor: Colors.transparent,
                        borderColor: Colors.white,);
  }

  // NOTE: Factory constructors for Hackathon and Test Statuses would also be here

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: (color ?? AppTheme.primaryColor).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color ?? AppTheme.primaryColor, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color ?? AppTheme.primaryColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
