import 'package:flutter/material.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';
import '../../../../core/utils/portfolio_actions.dart';
import '../../../../core/widgets/editorial_buttons.dart';
import '../../../../core/widgets/editorial_divider.dart';
import '../../../../core/widgets/editorial_icons.dart';
import '../../../../core/widgets/tech_tag.dart';
import '../../domain/entities/project_entity.dart';
import 'project_media_frame.dart';

/// Magazine-styled editorial showcase card for each featured production app.
class ProjectShowcaseCard extends StatelessWidget {
  const ProjectShowcaseCard({
    super.key,
    required this.project,
    required this.onViewDetails,
  });

  final ProjectEntity project;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final previewContributions = project.contributions.take(3).toList();

    return Container(
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: palette.border),
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header index & industry line
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'PROJECT ${project.numberLabel}',
                style: AppTypography.label(
                  color: palette.primaryAccent,
                  size: 11,
                  weight: FontWeight.w600,
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  project.industry.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: AppTypography.label(
                    color: palette.mutedText,
                    size: 10.5,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),

          // Large Editorial Project Photograph
          InkWell(
            onTap: onViewDetails,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: ProjectMediaFrame(project: project),
          ),
          const SizedBox(height: AppSpacing.md),

          Text(
            project.title,
            style: context.textTheme.headlineMedium,
          ),
          const SizedBox(height: 2),
          Text(
            project.subtitle,
            style: context.textTheme.titleSmall?.copyWith(
              color: palette.secondaryAccent,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            project.description,
            style: context.textTheme.bodyMedium,
          ),

          const EditorialDivider(verticalPadding: AppSpacing.md),

          Text(
            'KEY CONTRIBUTIONS',
            style: AppTypography.label(
              color: palette.mutedText,
              size: 10.5,
              letterSpacing: 1.3,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          for (final item in previewContributions)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Container(
                      width: 4.5,
                      height: 4.5,
                      decoration: BoxDecoration(
                        color: palette.primaryAccent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      item,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: palette.primaryText,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final tech in project.technologies.take(6))
                TechTag(label: tech),
              if (project.technologies.length > 6)
                TechTag(label: '+${project.technologies.length - 6}'),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              EditorialPrimaryButton(
                label: 'View Details',
                icon: Icons.arrow_forward_rounded,
                onPressed: onViewDetails,
              ),
              if (project.playStoreUrl != null &&
                  project.playStoreUrl!.trim().isNotEmpty)
                IconButton(
                  tooltip: 'Play Store',
                  onPressed: () => PortfolioActions.openStoreUrl(
                    context,
                    url: project.playStoreUrl!,
                    storeName: 'Play Store',
                    projectTitle: project.title,
                  ),
                  icon: EditorialBrandIcon.playStore(
                    color: palette.primaryText,
                    size: 18,
                  ),
                ),
              if (project.appStoreUrl != null &&
                  project.appStoreUrl!.trim().isNotEmpty)
                IconButton(
                  tooltip: 'App Store',
                  onPressed: () => PortfolioActions.openStoreUrl(
                    context,
                    url: project.appStoreUrl!,
                    storeName: 'App Store',
                    projectTitle: project.title,
                  ),
                  icon: EditorialBrandIcon.appStore(
                    color: palette.primaryText,
                    size: 18,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
