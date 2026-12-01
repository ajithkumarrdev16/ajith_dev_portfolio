import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/animations/editorial_reveal.dart';
import '../../../../core/config/portfolio_config.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';
import '../../../../core/utils/portfolio_actions.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/editorial_buttons.dart';
import '../../../../core/widgets/editorial_divider.dart';
import '../../../../core/widgets/section_header.dart';
import '../widgets/typographic_stat.dart';

/// Ivory Editorial About Me screen featuring profile photography, narrative, and typographic stats.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    const profile = PortfolioConfig.profile;
    final horizontalPadding = Responsive.horizontalPadding(context);

    final stats = [
      TypographicStat.numeric(
        target: profile.experienceYears,
        suffix: '+',
        label: 'Years Experience',
      ),
      TypographicStat.numeric(
        target: profile.featuredProjectsCount,
        suffix: '',
        label: 'Featured Projects',
      ),
      const TypographicStat.label(
        value: 'Android & iOS',
        label: 'Cross-Platform',
      ),
      const TypographicStat.label(
        value: 'Multiple',
        label: 'Industry Domains',
      ),
    ];

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: AppSpacing.xl,
      ),
      child: ResponsiveContentBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EditorialReveal(
              child: SectionHeader(
                eyebrow: 'A LITTLE ABOUT ME',
                title: profile.aboutHeading,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Asymmetric Portrait & Bio Block
            EditorialReveal(
              delay: AppDurations.staggerDelay,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 600;
                  final portrait = Container(
                    decoration: BoxDecoration(
                      color: palette.card,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      border: Border.all(color: palette.border),
                    ),
                    padding: const EdgeInsets.all(AppSpacing.xs),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.xs),
                      child: AspectRatio(
                        aspectRatio: isWide ? 4 / 4.6 : 4 / 4.3,
                        child: Image.asset(
                          profile.profileImageAssetPath,
                          fit: BoxFit.cover,
                          alignment: const Alignment(0, -0.88),
                          errorBuilder: (_, _, _) => Container(
                            color: palette.secondaryBackground,
                            child: Center(
                              child: Text(
                                profile.monogram,
                                style: context.textTheme.displaySmall,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );

                  final bio = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.fullName,
                        style: context.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${profile.role} • ${profile.locationFull}',
                        style: AppTypography.label(
                          color: palette.primaryAccent,
                          size: 11.5,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      for (int i = 0; i < profile.aboutParagraphs.length; i++) ...[
                        Text(
                          profile.aboutParagraphs[i],
                          style: context.textTheme.bodyLarge,
                        ),
                        if (i < profile.aboutParagraphs.length - 1)
                          const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  );

                  if (!isWide) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        portrait,
                        const SizedBox(height: AppSpacing.lg),
                        bio,
                      ],
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 4, child: portrait),
                      const SizedBox(width: AppSpacing.xl),
                      Expanded(flex: 6, child: bio),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Typographic Statistics Row/Grid
            EditorialReveal(
              delay: AppDurations.staggerDelay * 2,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 600 ? 4 : 2;
                  final cellWidth =
                      (constraints.maxWidth - (cols - 1) * AppSpacing.md) / cols;
                  return Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.md,
                    children: [
                      for (final stat in stats)
                        SizedBox(width: cellWidth, child: stat),
                    ],
                  );
                },
              ),
            ),

            const EditorialDivider(verticalPadding: AppSpacing.xl),

            // Key Highlights
            EditorialReveal(
              delay: AppDurations.staggerDelay * 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CORE FOCUS',
                    style: AppTypography.label(
                      color: palette.primaryAccent,
                      size: 11,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  for (final item in profile.aboutHighlights) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 8),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: palette.primaryAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Text(
                              item,
                              style: context.textTheme.bodyLarge?.copyWith(
                                color: palette.primaryText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const EditorialDivider(),
                  ],
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            EditorialReveal(
              delay: AppDurations.staggerDelay * 4,
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  EditorialPrimaryButton(
                    label: 'Tools of My Craft',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () => context.go('/skills'),
                  ),
                  EditorialSecondaryButton(
                    label: 'Experience Timeline',
                    onPressed: () => context.go('/experience'),
                  ),
                  EditorialSecondaryButton(
                    label: 'Education',
                    onPressed: () => context.go('/education'),
                  ),
                  EditorialSecondaryButton(
                    label: 'Download Resume',
                    icon: Icons.download_outlined,
                    onPressed: () =>
                        PortfolioActions.openOrPreviewResume(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
