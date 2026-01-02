import 'package:flutter/material.dart';
import '../models/pitch_model.dart';
import '../utils/constants.dart';

class StatusBadge extends StatelessWidget {
  final PitchStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: _getStatusColor().withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppBorderRadius.sm),
        border: Border.all(color: _getStatusColor().withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_getStatusIcon(), size: 14, color: _getStatusColor()),
          const SizedBox(width: 4),
          Text(
            _getStatusText(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _getStatusColor(),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor() {
    switch (status) {
      case PitchStatus.pending:
        return AppColors.warning;
      case PitchStatus.shortlisted:
        return AppColors.info;
      case PitchStatus.approved:
        return AppColors.success;
      case PitchStatus.rejected:
        return AppColors.error;
      case PitchStatus.funded:
        return AppColors.companyPurple;
    }
  }

  IconData _getStatusIcon() {
    switch (status) {
      case PitchStatus.pending:
        return Icons.hourglass_empty;
      case PitchStatus.shortlisted:
        return Icons.star;
      case PitchStatus.approved:
        return Icons.check_circle;
      case PitchStatus.rejected:
        return Icons.cancel;
      case PitchStatus.funded:
        return Icons.account_balance_wallet;
    }
  }

  String _getStatusText() {
    switch (status) {
      case PitchStatus.pending:
        return 'Pending';
      case PitchStatus.shortlisted:
        return 'Shortlisted';
      case PitchStatus.approved:
        return 'Approved';
      case PitchStatus.rejected:
        return 'Rejected';
      case PitchStatus.funded:
        return 'Funded';
    }
  }
}
