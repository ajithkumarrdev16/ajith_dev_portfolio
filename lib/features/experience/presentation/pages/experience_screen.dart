import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/animations/editorial_reveal.dart';
import '../../../../core/config/portfolio_config.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/editorial_buttons.dart';
import '../../../../core/widgets/section_header.dart';
import '../widgets/experience_timeline_entry.dart';

/// Vertical editorial timeline screen for Ajith Kumar's career progression.
class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.horizontalPadding(context);
    const experiences = PortfolioConfig.experiences;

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
            const EditorialReveal(
              child: SectionHeader(
                eyebrow: 'MY JOURNEY',
                title: 'Experience that shapes my work.',
                subtitle:
                    'Tap any role card to toggle responsibilities. Current position highlighted in terracotta.',
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            for (int i = 0; i < experiences.length; i++)
              EditorialReveal(
                delay: AppDurations.staggerDelay * (i + 1),
                child: ExperienceTimelineEntry(
                  experience: experiences[i],
                  isLast: i == experiences.length - 1,
                ),
              ),
            const SizedBox(height: AppSpacing.lg),
            EditorialReveal(
              delay: AppDurations.staggerDelay * (experiences.length + 1),
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  EditorialPrimaryButton(
                    label: 'Selected Projects',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () => context.go('/projects'),
                  ),
                  EditorialSecondaryButton(
                    label: 'Education',
                    onPressed: () => context.go('/education'),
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
