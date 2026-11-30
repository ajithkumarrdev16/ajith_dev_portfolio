import 'package:flutter/material.dart';

import '../../../../core/config/portfolio_config.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';
import '../../../../core/widgets/editorial_divider.dart';

/// Minimal Ivory Editorial education card with clean typography and thin rules.
class EducationEditorialCard extends StatelessWidget {
  const EducationEditorialCard({
    super.key,
    required this.education,
  });

  final EducationConfig education;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                education.duration,
                style: AppTypography.label(
                  color: palette.primaryAccent,
                  size: 12,
                  letterSpacing: 1.2,
                ),
              ),
              Icon(
                Icons.school_outlined,
                size: 20,
                color: palette.secondaryText,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            education.degree,
            style: context.textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            education.institution,
            style: context.textTheme.titleMedium?.copyWith(
              color: palette.secondaryText,
              fontWeight: FontWeight.w400,
            ),
          ),
          const EditorialDivider(verticalPadding: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'AGGREGATE SCORE',
                style: AppTypography.label(
                  color: palette.mutedText,
                  size: 11,
                  letterSpacing: 1.4,
                ),
              ),
              Text(
                education.percentage,
                style: context.textTheme.headlineSmall?.copyWith(
                  color: palette.primaryAccent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
