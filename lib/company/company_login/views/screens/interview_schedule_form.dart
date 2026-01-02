// lib/views/screens/interview_schedule_form.dart

import 'package:educourse/company/company_login/views/widgets/custom_text_field.dart';
import 'package:educourse/company/company_login/views/widgets/gradient_button.dart';
import 'package:educourse/company/company_login/views/widgets/top_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';

import '../../theme/app_theme.dart';

class InterviewScheduleForm extends StatefulWidget {
  final String applicantName;
  final String applicantId;

  const InterviewScheduleForm({
    super.key,
    required this.applicantName,
    required this.applicantId,
  });

  @override
  State<InterviewScheduleForm> createState() => _InterviewScheduleFormState();
}

class _InterviewScheduleFormState extends State<InterviewScheduleForm> {
  final _formKey = GlobalKey<FormState>();
  DateTime _interviewDate = DateTime.now().add(const Duration(days: 3));
  TimeOfDay _interviewTime = const TimeOfDay(hour: 10, minute: 0);
  String _platform = 'Google Meet';
  final TextEditingController _interviewerController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  final List<String> _mockPlatforms = [
    'Google Meet',
    'Zoom',
    'Microsoft Teams',
    'Company Custom Platform',
  ];

  Future<void> _selectDateTime() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: _interviewDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (date != null) {
      final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: _interviewTime,
      );
      if (time != null) {
        setState(() {
          _interviewDate = date;
          _interviewTime = time;
        });
      }
    }
  }

  void _scheduleInterview() {
    if (_formKey.currentState!.validate()) {
      // Logic to actually schedule the interview (e.g., update job status, send notification)
      final scheduledDateTime = DateTime(
        _interviewDate.year,
        _interviewDate.month,
        _interviewDate.day,
        _interviewTime.hour,
        _interviewTime.minute,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Interview scheduled for ${widget.applicantName} on ${DateFormat('MMM dd, hh:mm a').format(scheduledDateTime)} via $_platform.',
          ),
          backgroundColor: AppTheme.primaryColor,
        ),
      );
      // In a real app, this would trigger:
      // 1. applicantsController.updateApplicantStatus(widget.applicantId, ApplicantStatus.interviewScheduled);
      // 2. NotificationService.sendEmail(scheduledDateTime, _interviewerController.text, _platform);

      Navigator.pop(context); // Close form
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopAppBar(
        centerTitle: true,
        title: 'Schedule Interview',
        onBackPressed: () => Navigator.pop(context), backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Scheduling for: ${widget.applicantName}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),

              // Date/Time Selection
              _DateTimeControl(
                icon: LucideIcons.calendar,
                label: 'Date & Time',
                value:
                    '${DateFormat('MMM dd, yyyy').format(_interviewDate)} at ${_interviewTime.format(context)}',
                onTap: _selectDateTime,
              ),
              const SizedBox(height: 16),

              // Interviewer Field
              CustomTextField(
                controller: _interviewerController,
                labelText: 'Interviewer Name',
                hintText: 'e.g., Jane Doe (Sr. Manager)',
                prefixIcon: const Icon(LucideIcons.userCheck),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Interviewer is required' : null,
              ),
              const SizedBox(height: 16),

              // Platform Selection
              DropdownButtonFormField<String>(
                value: _platform,
                decoration: const InputDecoration(
                  labelText: 'Online Platform',
                  prefixIcon: Icon(LucideIcons.video),
                ),
                items: _mockPlatforms.map((platform) {
                  return DropdownMenuItem(
                    value: platform,
                    child: Text(platform),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _platform = value!),
              ),
              const SizedBox(height: 24),

              // Notes
              CustomTextField(
                controller: _notesController,
                labelText: 'Interview Notes',
                hintText: 'E.g., Focus on system design.',
                maxLines: 3,
              ),
              const SizedBox(height: 40),

              // Schedule Button
              GradientButton(
                text: 'Confirm & Send Invite',
                onPressed: _scheduleInterview,
                width: double.infinity, colors: [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateTimeControl extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _DateTimeControl({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.mutedColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.primaryColor),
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
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              LucideIcons.edit,
              size: 20,
              color: AppTheme.mutedForeground,
            ),
          ],
        ),
      ),
    );
  }
}
