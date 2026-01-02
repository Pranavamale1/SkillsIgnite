import 'package:flutter/material.dart';
import '../models/pitch_model.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import 'status_badge.dart';

class PitchCard extends StatelessWidget {
  final Pitch pitch;
  final VoidCallback? onTap;

  const PitchCard({super.key, required this.pitch, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppBorderRadius.lg),
        side: BorderSide(color: AppColors.gray200),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppBorderRadius.lg),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      pitch.title,
                      style: AppTextStyles.heading4,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  StatusBadge(status: pitch.status),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),

              // Tagline
              Text(
                pitch.tagline,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.gray600,
                  fontStyle: FontStyle.italic,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.md),

              // Category Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _getCategoryColor(pitch.category).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                  border: Border.all(
                    color: _getCategoryColor(pitch.category).withOpacity(0.3),
                  ),
                ),
                child: Text(
                  pitch.category.displayName,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _getCategoryColor(pitch.category),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Student Info & Funding
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.person,
                            size: 16,
                            color: AppColors.gray500,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            pitch.studentName,
                            style: AppTextStyles.bodySmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.school,
                            size: 16,
                            color: AppColors.gray500,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            pitch.institutionName,
                            style: AppTextStyles.caption,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        Helpers.formatCurrency(pitch.fundingRequested),
                        style: AppTextStyles.heading4.copyWith(
                          color: AppColors.success,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('Requested', style: AppTextStyles.caption),
                    ],
                  ),
                ],
              ),

              // Footer
              const SizedBox(height: AppSpacing.md),
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Icon(Icons.visibility, size: 16, color: AppColors.gray500),
                  const SizedBox(width: 4),
                  Text('${pitch.views} views', style: AppTextStyles.caption),
                  const SizedBox(width: AppSpacing.md),
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: AppColors.gray500,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    Helpers.formatDate(pitch.createdAt),
                    style: AppTextStyles.caption,
                  ),
                  const Spacer(),
                  if (pitch.teamMembers.isNotEmpty)
                    Row(
                      children: [
                        Icon(Icons.group, size: 16, color: AppColors.gray500),
                        const SizedBox(width: 4),
                        Text(
                          '${pitch.teamMembers.length} members',
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(PitchCategory category) {
    switch (category) {
      case PitchCategory.aiMl:
        return AppColors.studentBlue;
      case PitchCategory.iot:
        return AppColors.companyPurple;
      case PitchCategory.webMobile:
        return AppColors.success;
      case PitchCategory.fintech:
        return AppColors.warning;
      case PitchCategory.healthtech:
        return const Color(0xFFEC4899);
      case PitchCategory.edtech:
        return const Color(0xFF14B8A6);
      case PitchCategory.greentech:
        return const Color(0xFF10B981);
      case PitchCategory.blockchain:
        return const Color(0xFF6366F1);
    }
  }
}
