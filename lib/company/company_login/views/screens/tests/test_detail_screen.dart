// lib/views/screens/tests/test_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../../controllers/tests_controller.dart';
import '../../../theme/app_theme.dart';
import '../../widgets/top_app_bar.dart';
import '../../widgets/status_chip.dart';
import '../../widgets/gradient_button.dart';
import 'test_creation_screen.dart';

class TestDetailScreen extends StatelessWidget {
  final String testId;

  const TestDetailScreen({super.key, required this.testId});

  @override
  Widget build(BuildContext context) {
    final testsController = Provider.of<TestsController>(context);
    final test = testsController.getTestById(testId);

    if (test == null) {
      return const Scaffold(
        appBar: TopAppBar(title: 'Test Not Found', centerTitle: true, backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,),
        body: Center(child: Text('Assessment not found')),
      );
    }

    void shareTest() {
      final String text =
          '📝 Assessment: ${test.title}\n'
          'Type: ${test.testType}\n'
          'Duration: ${test.duration} mins\n'
          'Deadline: ${DateFormat('MMM dd, yyyy').format(test.timeline.regEnd)}\n';
      Share.share(text, subject: 'Check out this Assessment');
    }

    void deleteTest() {
      testsController.deleteTest(testId);
      Navigator.pop(context);
    }

    Widget buildInfoRow(IconData icon, String label, String value) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppTheme.mutedForeground),
            const SizedBox(width: 8),
            Text(
              '$label: ',
              style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground),
            ),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: TopAppBar(
        centerTitle: true,
        title: 'Assessment Details',
        onBackPressed: () => Navigator.pop(context),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.edit),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => TestCreationScreen(editingTest: test),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(LucideIcons.trash2, color: AppTheme.errorColor),
            onPressed: deleteTest,
          ),
        ], backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER & STATUS ---
            Container(
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.tealBlueGradient.colors.last.withOpacity(0.5),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StatusChip(
                    text: test.status.toString().split('.').last,
                    color: AppTheme.tealBlueGradient.colors.last, fontSize: 10, backgroundColor: Colors.transparent,
                        borderColor: Colors.white,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    test.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${test.testType} • ${test.difficulty}',
                    style: TextStyle(color: AppTheme.mutedForeground),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // --- KEY METRICS ---
            buildInfoRow(
              LucideIcons.users,
              'Candidates Registered',
              test.candidates.toString(),
            ),
            buildInfoRow(
              LucideIcons.clock,
              'Test Duration',
              '${test.duration} minutes',
            ),
            buildInfoRow(
              LucideIcons.hash,
              'Total Questions',
              test.questions.toString(),
            ),
            buildInfoRow(
              LucideIcons.eye,
              'Proctored',
              test.isProctored ? 'Yes' : 'No',
            ),

            const SizedBox(height: 32),

            // --- TIMELINE ---
            Text(
              'Assessment Timeline',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            buildInfoRow(
              LucideIcons.calendar,
              'Registration Ends',
              DateFormat('MMM dd, yyyy').format(test.timeline.regEnd),
            ),
            buildInfoRow(
              LucideIcons.clock,
              'Test Window',
              DateFormat('MMM dd, hh:mm a').format(test.timeline.testStart),
            ),
            buildInfoRow(
              LucideIcons.trophy,
              'Results Date',
              DateFormat('MMM dd, yyyy').format(test.timeline.results),
            ),

            const SizedBox(height: 32),

            // --- ACTIONS ---
            GradientButton(
              text: 'View Results/Candidates',
              onPressed: () {},
              width: double.infinity, colors: [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: shareTest,
              icon: const Icon(LucideIcons.share2),
              label: const Text('Share Assessment Link'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
