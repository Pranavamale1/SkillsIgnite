// lib/views/screens/help_and_support_screen.dart

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';
import '../widgets/top_app_bar.dart';
import '../widgets/custom_text_field.dart'; // Make sure this is correctly imported

class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

  void _showReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Send Report to Admin'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Using the CustomTextField component for professional styling
            CustomTextField(
              labelText: 'Describe Issue',
              hintText: 'e.g., I cannot upload my company logo.',
              maxLines: 4,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Report Sent! Admin will review shortly.'),
                ),
              );
            },
            child: const Text(
              'Submit',
              style: TextStyle(color: AppTheme.primaryColor),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopAppBar(
        centerTitle: true,
        title: 'Help & Support',
        onBackPressed: () => Navigator.pop(context), backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to TechCorp Support',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Text(
              'Find answers, check FAQs, or contact our support team.',
              style: TextStyle(color: AppTheme.mutedForeground),
            ),
            const SizedBox(height: 24),

            // --- 1. Quick Contact Card (Professional Style) ---
            Card(
              elevation: 4,
              child: Column(
                children: [
                  _SupportTile(
                    icon: LucideIcons.mail,
                    title: 'Email Support',
                    subtitle: 'support@techcorp.com',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Opening Email Client...')),
                    ),
                  ),
                  const Divider(height: 1),
                  _SupportTile(
                    icon: LucideIcons.phone,
                    title: 'Call Helpdesk',
                    subtitle: '+91 987 654 3210',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Dialing Helpdesk...')),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // --- 2. Report/Contact Admin Button ---
            const Text(
              'Need further assistance?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => _showReportDialog(context),
              icon: const Icon(LucideIcons.send, color: AppTheme.errorColor),
              label: const Text('Send Report / Contact Admin'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                foregroundColor: AppTheme.errorColor,
                side: const BorderSide(color: AppTheme.errorColor),
              ),
            ),
            const SizedBox(height: 32),

            // --- 3. FAQ/Documentation ---
            const Text(
              'Frequently Asked Questions (FAQs)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            _FaqItem(
              question: 'How do I submit my documents for verification?',
              answer:
                  'Go to Settings > Company Information, click "Upload Documents," and submit the required PDF/image files.',
            ),
            _FaqItem(
              question: 'Why is my job posting showing "Pending"?',
              answer:
                  'Job postings are marked "Pending" until verified by an Admin, usually within 24 hours.',
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SupportTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: AppTheme.primaryColor),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: AppTheme.mutedForeground),
      ),
      trailing: const Icon(LucideIcons.chevronRight),
      onTap: onTap,
    );
  }
}

class _FaqItem extends StatelessWidget {
  final String question;
  final String answer;

  const _FaqItem({required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        childrenPadding: const EdgeInsets.all(16).copyWith(top: 0),
        children: [
          Text(
            answer,
            style: TextStyle(color: AppTheme.mutedForeground, height: 1.5),
          ),
        ],
      ),
    );
  }
}
