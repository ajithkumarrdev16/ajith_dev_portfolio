import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/animations/editorial_reveal.dart';
import '../../../../core/config/portfolio_config.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/editorial_buttons.dart';
import '../../../../core/widgets/section_header.dart';
import '../widgets/education_editorial_card.dart';

/// Editorial Education screen presenting Ajith's B.Sc. Computer Science record.
class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.horizontalPadding(context);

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
                eyebrow: 'ACADEMIC CREDENTIAL',
                title: 'Education.',
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const EditorialReveal(
              delay: AppDurations.staggerDelay,
              child: EducationEditorialCard(
                education: PortfolioConfig.education,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            EditorialReveal(
              delay: AppDurations.staggerDelay * 2,
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  EditorialPrimaryButton(
                    label: 'Professional Experience',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () => context.go('/experience'),
                  ),
                  EditorialSecondaryButton(
                    label: 'Selected Work',
                    onPressed: () => context.go('/projects'),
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
