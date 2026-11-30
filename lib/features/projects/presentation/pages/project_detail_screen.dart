import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/animations/editorial_reveal.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/services/firebase_service.dart';
import '../../../../core/typography/app_typography.dart';
import '../../../../core/utils/portfolio_actions.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/editorial_buttons.dart';
import '../../../../core/widgets/editorial_divider.dart';
import '../../../../core/widgets/tech_tag.dart';
import '../../domain/entities/project_entity.dart';
import '../widgets/project_media_frame.dart';

/// Magazine-style 5-part case study layout (01 through 05).
class ProjectDetailScreen extends StatefulWidget {
  const ProjectDetailScreen({
    super.key,
    required this.project,
  });

  final ProjectEntity project;

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  @override
  void initState() {
    super.initState();
    sl<FirebaseService>().logEvent(
      'view_project_detail',
      parameters: {'project_id': widget.project.id},
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final project = widget.project;
    final horizontalPadding = Responsive.horizontalPadding(context);

    return Scaffold(
      backgroundColor: palette.background,
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: palette.background,
              border: Border(bottom: BorderSide(color: palette.border)),
            ),
            child: SafeArea(
              bottom: false,
              child: SizedBox(
                height: 56,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Back',
                        onPressed: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/projects');
                          }
                        },
                        icon: Icon(
                          Icons.arrow_back_rounded,
                          color: palette.primaryText,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'PROJECT ${project.numberLabel}',
                        style: AppTypography.label(
                          color: palette.primaryAccent,
                          size: 11,
                          letterSpacing: 1.4,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        project.industry.toUpperCase(),
                        style: AppTypography.label(
                          color: palette.mutedText,
                          size: 10.5,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: AppSpacing.xl,
              ),
              child: ResponsiveContentBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 01 / PROJECT OVERVIEW
                    _CaseStudyLabel('01 / PROJECT OVERVIEW'),
                    const SizedBox(height: AppSpacing.sm),
                    EditorialReveal(
                      child: Text(
                        project.title,
                        style: context.textTheme.displayMedium,
                      ),
                    ),
                    const SizedBox(height: 6),
                    EditorialReveal(
                      delay: const Duration(milliseconds: 60),
                      child: Text(
                        project.subtitle,
                        style: context.textTheme.headlineSmall?.copyWith(
                          color: palette.primaryAccent,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ProjectMediaFrame(
                      project: project,
                      aspectRatio: 16 / 9.5,
                      enableVideo: project.backgroundVideoAssetPath != null,
                    ),

                    const EditorialDivider(verticalPadding: AppSpacing.xl),

                    // 02 / THE PRODUCT
                    EditorialReveal(
                      delay: AppDurations.staggerDelay,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _CaseStudyLabel('02 / THE PRODUCT'),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            project.description,
                            style: context.textTheme.bodyLarge?.copyWith(
                              color: palette.primaryText,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const EditorialDivider(verticalPadding: AppSpacing.xl),

                    // 03 / MY CONTRIBUTIONS
                    EditorialReveal(
                      delay: AppDurations.staggerDelay * 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _CaseStudyLabel('03 / MY CONTRIBUTIONS'),
                          const SizedBox(height: AppSpacing.md),
                          for (int i = 0; i < project.contributions.length; i++) ...[
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 28,
                                    child: Text(
                                      (i + 1).toString().padLeft(2, '0'),
                                      style: AppTypography.label(
                                        color: palette.primaryAccent,
                                        size: 11,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      project.contributions[i],
                                      style: context.textTheme.bodyMedium?.copyWith(
                                        color: palette.primaryText,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (i < project.contributions.length - 1)
                              const EditorialDivider(),
                          ],
                        ],
                      ),
                    ),

                    const EditorialDivider(verticalPadding: AppSpacing.xl),

                    // 04 / TECHNOLOGIES USED
                    EditorialReveal(
                      delay: AppDurations.staggerDelay * 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _CaseStudyLabel('04 / TECHNOLOGIES USED'),
                          const SizedBox(height: AppSpacing.md),
                          Wrap(
                            spacing: AppSpacing.xs,
                            runSpacing: AppSpacing.xs,
                            children: [
                              for (final tech in project.technologies)
                                TechTag(label: tech),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const EditorialDivider(verticalPadding: AppSpacing.xl),

                    // 05 / APPLICATION LINKS
                    EditorialReveal(
                      delay: AppDurations.staggerDelay * 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _CaseStudyLabel('05 / APPLICATION LINKS'),
                          const SizedBox(height: AppSpacing.md),
                          if (project.hasStoreLinks)
                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.sm,
                              children: [
                                if (project.playStoreUrl != null &&
                                    project.playStoreUrl!.trim().isNotEmpty)
                                  EditorialPrimaryButton(
                                    label: 'Google Play',
                                    icon: Icons.open_in_new_rounded,
                                    onPressed: () =>
                                        PortfolioActions.openStoreUrl(
                                      context,
                                      url: project.playStoreUrl!,
                                      storeName: 'Play Store',
                                      projectTitle: project.title,
                                    ),
                                  ),
                                if (project.appStoreUrl != null &&
                                    project.appStoreUrl!.trim().isNotEmpty)
                                  EditorialSecondaryButton(
                                    label: 'App Store',
                                    icon: Icons.open_in_new_rounded,
                                    onPressed: () =>
                                        PortfolioActions.openStoreUrl(
                                      context,
                                      url: project.appStoreUrl!,
                                      storeName: 'App Store',
                                      projectTitle: project.title,
                                    ),
                                  ),
                              ],
                            )
                          else
                            Text(
                              'Store links are omitted until public URLs are configured in PortfolioConfig.',
                              style: context.textTheme.bodySmall,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CaseStudyLabel extends StatelessWidget {
  const _CaseStudyLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.label(
        color: context.palette.primaryAccent,
        size: 11,
        weight: FontWeight.w600,
        letterSpacing: 1.5,
      ),
    );
  }
}
