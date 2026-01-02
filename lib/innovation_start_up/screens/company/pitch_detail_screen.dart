import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../models/pitch_model.dart';
import '../../models/transaction_model.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/status_badge.dart';

class PitchDetailScreen extends StatelessWidget {
  final Pitch pitch;

  const PitchDetailScreen({super.key, required this.pitch});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pitch Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title & Status
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    pitch.title,
                    style: AppTextStyles.heading2,
                  ),
                ),
                StatusBadge(status: pitch.status),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),

            // Tagline
            Text(
              pitch.tagline,
              style: AppTextStyles.bodyLarge.copyWith(
                fontStyle: FontStyle.italic,
                color: AppColors.gray600,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Category
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: AppColors.studentBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                border: Border.all(color: AppColors.studentBlue.withOpacity(0.3)),
              ),
              child: Text(
                pitch.category.displayName,
                style: TextStyle(
                  color: AppColors.studentBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Student Info
            _buildSection(
              'Student Information',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow(Icons.person, 'Name', pitch.studentName),
                  const SizedBox(height: AppSpacing.sm),
                  _buildInfoRow(Icons.school, 'Institution', pitch.institutionName),
                  if (pitch.teamMembers.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.sm),
                    _buildInfoRow(
                      Icons.group,
                      'Team',
                      '${pitch.teamMembers.length} members',
                    ),
                  ],
                ],
              ),
            ),

            // Description
            _buildSection(
              'Project Description',
              Text(
                pitch.description,
                style: AppTextStyles.body,
              ),
            ),

            // Funding
            _buildSection(
              'Funding Details',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Requested Amount:', style: AppTextStyles.body),
                      Text(
                        Helpers.formatCurrency(pitch.fundingRequested),
                        style: AppTextStyles.heading3.copyWith(
                          color: AppColors.success,
                        ),
                      ),
                    ],
                  ),
                  if (pitch.fundedAmount != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Funded Amount:', style: AppTextStyles.body),
                        Text(
                          Helpers.formatCurrency(pitch.fundedAmount!),
                          style: AppTextStyles.heading3.copyWith(
                            color: AppColors.companyPurple,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            // AI Summary
            if (pitch.aiSummary != null)
              _buildSection(
                'AI-Generated Summary',
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.info.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppBorderRadius.md),
                    border: Border.all(color: AppColors.info.withOpacity(0.3)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.auto_awesome, color: AppColors.info),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          pitch.aiSummary!,
                          style: AppTextStyles.body,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: AppSpacing.xl),

            // Action Buttons
            if (pitch.status != PitchStatus.funded)
              _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.lg),
        Text(title, style: AppTextStyles.heading4),
        const SizedBox(height: AppSpacing.md),
        content,
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.gray500),
        const SizedBox(width: AppSpacing.sm),
        Text('$label: ', style: AppTextStyles.bodySmall.copyWith(
          color: AppColors.gray600,
        )),
        Text(value, style: AppTextStyles.body),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (pitch.status == PitchStatus.pending)
          ElevatedButton.icon(
            onPressed: () => _shortlistPitch(context),
            icon: const Icon(Icons.star),
            label: const Text('Shortlist'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.info,
              padding: const EdgeInsets.all(AppSpacing.md),
            ),
          ),
        const SizedBox(height: AppSpacing.sm),
        ElevatedButton.icon(
          onPressed: () => _showFundDialog(context),
          icon: const Icon(Icons.account_balance_wallet),
          label: const Text('Fund This Pitch'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.success,
            padding: const EdgeInsets.all(AppSpacing.md),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        OutlinedButton.icon(
          onPressed: () {
            // Reject pitch
          },
          icon: const Icon(Icons.cancel),
          label: const Text('Reject'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.error,
            padding: const EdgeInsets.all(AppSpacing.md),
          ),
        ),
      ],
    );
  }

  void _shortlistPitch(BuildContext context) {
    final provider = Provider.of<AppProvider>(context, listen: false);
    final companyId = provider.currentUser!.id;
    
    provider.shortlistPitch(pitch.id, companyId);
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pitch shortlisted successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _showFundDialog(BuildContext context) {
    final amountController = TextEditingController(
      text: pitch.fundingRequested.toString(),
    );
    PaymentMethod selectedMethod = PaymentMethod.bankTransfer;
    final notesController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Fund This Pitch'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: amountController,
                decoration: const InputDecoration(
                  labelText: 'Amount (₹)',
                  prefixText: '₹ ',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<PaymentMethod>(
                value: selectedMethod,
                decoration: const InputDecoration(
                  labelText: 'Payment Method',
                ),
                items: PaymentMethod.values.map((method) {
                  return DropdownMenuItem(
                    value: method,
                    child: Text(method.toString().split('.').last),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    selectedMethod = value;
                  }
                },
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                ),
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final provider = Provider.of<AppProvider>(context, listen: false);
              final user = provider.currentUser!;
              
              provider.fundPitch(
                pitchId: pitch.id,
                companyId: user.id,
                companyName: user.companyName!,
                amount: double.parse(amountController.text),
                paymentMethod: selectedMethod,
                notes: notesController.text.isNotEmpty ? notesController.text : null,
              );
              
              Navigator.pop(context);
              Navigator.pop(context);
              
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Funding transfer initiated!'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text('Confirm & Fund'),
          ),
        ],
      ),
    );
  }
}
