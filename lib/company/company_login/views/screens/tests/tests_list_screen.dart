// lib/views/screens/tests/tests_list_screen.dart

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../../controllers/tests_controller.dart';
import '../../../theme/app_theme.dart';
import '../../widgets/top_app_bar.dart';
import '../../widgets/status_chip.dart';
import 'test_creation_screen.dart'; // Target for creation/editing
// Target for detail view

class TestsListScreen extends StatelessWidget {
  const TestsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final testsController = Provider.of<TestsController>(context);

    return Scaffold(
      appBar: const TopAppBar(title: 'Assessment Management',backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,),
      body: testsController.tests.isEmpty
          ? const Center(child: Text('No assessments created yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: testsController.tests.length,
              itemBuilder: (context, index) {
                final test = testsController.tests[index];
                return _AssessmentCard(test: test);
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // This button correctly opens the Creation Form
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TestCreationScreen()),
          );
        },
        icon: const Icon(LucideIcons.plus),
        label: const Text('Create New Assessment'),
      ),
    );
  }
}

class _AssessmentCard extends StatelessWidget {
  final dynamic test;

  const _AssessmentCard({required this.test});

  Color _getStatusColor(String status) {
    switch (status.toString().split('.').last) {
      case 'active':
        return const Color(0xFF4CAF50);
      case 'upcoming':
        return const Color(0xFFFFA726);
      case 'completed':
        return AppTheme.mutedForeground;
      default:
        return AppTheme.primaryColor;
    }
  }

  void _editTest(BuildContext context, dynamic test) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TestCreationScreen(editingTest: test)),
    );
  }

  void _deleteTest(BuildContext context, String testId) {
    Provider.of<TestsController>(context, listen: false).deleteTest(testId);
  }

  void _shareTest(BuildContext context, dynamic test) {
    final String text =
        '📝 Coding Contest: ${test.title}\n'
        'Difficulty: ${test.difficulty}\n'
        'Duration: ${test.duration} mins\n'
        'Deadline: ${DateFormat('MMM dd, yyyy').format(test.timeline.regEnd)}\n'
        '🔗 Join the challenge!';

    Share.share(text, subject: test.title);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        // --- OUTER CONTAINER: Rich Gradient Border (Teal/Cyan Look) ---
        decoration: BoxDecoration(
          gradient: AppTheme.tealBlueGradient,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppTheme.secondaryColor.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Container(
          margin: const EdgeInsets.all(
            1.5,
          ), // Creates the clean gradient border
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon Block
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.secondaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      LucideIcons.code,
                      color: AppTheme.secondaryColor,
                      size: 22,
                    ),
                  ),

                  StatusChip(
                    text: test.status.toString().split('.').last,
                    color: _getStatusColor(test.status.toString()), fontSize: 10, backgroundColor: Colors.transparent,
                        borderColor: Colors.white,
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Title and Type
              Text(
                test.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${test.testType} • ${test.difficulty} • ${test.duration} mins',
                style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground),
              ),

              const SizedBox(height: 16),

              // Key Stats
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _StatText(LucideIcons.users, '${test.candidates} Candidates'),
                  _StatText(
                    LucideIcons.calendar,
                    'Ends ${DateFormat('MMM dd').format(test.timeline.regEnd)}',
                  ),
                ],
              ),

              const Divider(height: 24),

              // Control Buttons (Edit/Share/Delete)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () => _shareTest(context, test),
                    icon: const Icon(LucideIcons.share2, size: 18),
                    label: const Text('Share'),
                  ),
                  TextButton.icon(
                    onPressed: () => _editTest(context, test),
                    icon: const Icon(LucideIcons.edit, size: 18),
                    label: const Text('Edit'),
                  ),
                  IconButton(
                    onPressed: () => _deleteTest(context, test.id),
                    icon: const Icon(
                      LucideIcons.trash2,
                      color: AppTheme.errorColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatText extends StatelessWidget {
  final IconData icon;
  final String text;

  const _StatText(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppTheme.mutedForeground),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(fontSize: 13, color: AppTheme.mutedForeground),
        ),
      ],
    );
  }
}
