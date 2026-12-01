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
import '../../../../core/widgets/editorial_icons.dart';

/// Warm Ivory Editorial showcase below the cinematic video hero.
class EditorialProfileShowcase extends StatelessWidget {
  const EditorialProfileShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    const profile = PortfolioConfig.profile;
    final horizontalPadding = Responsive.horizontalPadding(context);

    final directoryItems = [
      const _DirectoryItem(
        index: '01',
        title: 'About Me',
        subtitle: 'Background, mobile engineering focus & verified stats',
        route: '/about',
      ),
      const _DirectoryItem(
        index: '02',
        title: 'Technical Skills',
        subtitle: 'Tools of my craft across Flutter, architecture, APIs & SDKs',
        route: '/skills',
      ),
      const _DirectoryItem(
        index: '03',
        title: 'Professional Experience',
        subtitle: 'Career timeline from October 2023 to Present',
        route: '/experience',
      ),
      const _DirectoryItem(
        index: '04',
        title: 'Selected Projects',
        subtitle: 'Semingo, UngaRent, Care Daily, Mealhood & BRAKE TIME',
        route: '/projects',
      ),
      const _DirectoryItem(
        index: '05',
        title: 'Education',
        subtitle: 'B.Sc. Computer Science — Bharath University College',
        route: '/education',
      ),
      const _DirectoryItem(
        index: '06',
        title: 'Contact',
        subtitle: 'Direct channels, resume snapshot & Firestore inquiry form',
        route: '/contact',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Ivory Profile + Directory Section
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: AppSpacing.xxl,
          ),
          child: ResponsiveContentBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EditorialReveal(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 620;
                      if (!isWide) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _PortraitFrame(
                              imagePath: profile.profileImageAssetPath,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            _ProfileNarrativeColumn(),
                          ],
                        );
                      }

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 5,
                            child: _PortraitFrame(
                              imagePath: profile.profileImageAssetPath,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xl),
                          const Expanded(
                            flex: 6,
                            child: _ProfileNarrativeColumn(),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                const EditorialDivider(verticalPadding: AppSpacing.xl),

                EditorialReveal(
                  delay: AppDurations.staggerDelay,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'PORTFOLIO INDEX',
                        style: AppTypography.label(
                          color: palette.primaryAccent,
                          size: 11,
                          letterSpacing: 1.6,
                        ),
                      ),
                      Text(
                        '2023 – PRESENT',
                        style: AppTypography.label(
                          color: palette.mutedText,
                          size: 11,
                          letterSpacing: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                for (int i = 0; i < directoryItems.length; i++) ...[
                  EditorialReveal(
                    delay: Duration(milliseconds: 55 * i),
                    child: _DirectoryRow(item: directoryItems[i]),
                  ),
                  if (i < directoryItems.length - 1) const EditorialDivider(),
                ],
              ],
            ),
          ),
        ),

        // Dark Editorial Closing Band (#242424 / #F7F5EF)
        Container(
          color: palette.darkBackground,
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: AppSpacing.xxl,
          ),
          child: ResponsiveContentBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'HAVE A PROJECT IN MIND?',
                  style: AppTypography.label(
                    color: palette.primaryAccent,
                    size: 11,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  "Let's build something meaningful.",
                  style: context.textTheme.displaySmall?.copyWith(
                    color: palette.darkText,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Text(
                    'Available for cross-platform Flutter engineering, Clean Architecture systems, and product collaborations.',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: palette.darkText.withValues(alpha: 0.78),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    EditorialPrimaryButton(
                      label: 'Start a Conversation',
                      icon: Icons.arrow_forward_rounded,
                      onDarkSurface: true,
                      onPressed: () => context.go('/contact'),
                    ),
                    EditorialSecondaryButton(
                      label: 'LinkedIn',
                      onDarkSurface: true,
                      onPressed: () => PortfolioActions.openLinkedIn(context),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PortraitFrame extends StatelessWidget {
  const _PortraitFrame({required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: palette.border),
      ),
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.xs),
            child: AspectRatio(
              aspectRatio: 4 / 4.5,
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.88),
                errorBuilder: (_, _, _) => Container(
                  color: palette.secondaryBackground,
                  child: Center(
                    child: Text(
                      PortfolioConfig.profile.monogram,
                      style: context.textTheme.displayMedium?.copyWith(
                        color: palette.primaryAccent,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  PortfolioConfig.profile.fullName.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.label(
                    color: palette.primaryText,
                    size: 11,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                'FLUTTER • 3 YRS',
                style: AppTypography.label(
                  color: palette.primaryAccent,
                  size: 10.5,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileNarrativeColumn extends StatelessWidget {
  const _ProfileNarrativeColumn();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    const profile = PortfolioConfig.profile;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'A LITTLE ABOUT ME',
          style: AppTypography.label(
            color: palette.primaryAccent,
            size: 11,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          profile.aboutHeading,
          style: context.textTheme.headlineLarge,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          profile.aboutParagraphs.first,
          style: context.textTheme.bodyLarge,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          profile.aboutParagraphs[1],
          style: context.textTheme.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            EditorialPrimaryButton(
              label: 'Read Full Profile',
              icon: Icons.arrow_forward_rounded,
              onPressed: () => context.go('/about'),
            ),
            EditorialSecondaryButton(
              label: 'Download Resume',
              icon: Icons.download_outlined,
              onPressed: () => PortfolioActions.openOrPreviewResume(context),
            ),
            IconButton(
              tooltip: 'LinkedIn',
              onPressed: () => PortfolioActions.openLinkedIn(context),
              icon: EditorialBrandIcon.linkedin(
                color: palette.primaryText,
                size: 19,
              ),
            ),
            if (profile.githubUrl.trim().isNotEmpty)
              IconButton(
                tooltip: 'GitHub',
                onPressed: () => PortfolioActions.openGitHub(context),
                icon: EditorialBrandIcon.github(
                  color: palette.primaryText,
                  size: 19,
                ),
              ),
            IconButton(
              tooltip: 'Email',
              onPressed: () => PortfolioActions.openEmail(context),
              icon: Icon(
                Icons.mail_outline_rounded,
                color: palette.primaryText,
                size: 20,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DirectoryItem {
  const _DirectoryItem({
    required this.index,
    required this.title,
    required this.subtitle,
    required this.route,
  });

  final String index;
  final String title;
  final String subtitle;
  final String route;
}

class _DirectoryRow extends StatelessWidget {
  const _DirectoryRow({required this.item});

  final _DirectoryItem item;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return InkWell(
      onTap: () => context.go(item.route),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 34,
              child: Text(
                item.index,
                style: AppTypography.label(
                  color: palette.primaryAccent,
                  size: 12,
                  weight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: context.textTheme.titleLarge),
                  const SizedBox(height: 2),
                  Text(item.subtitle, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Icon(
              Icons.arrow_forward_rounded,
              size: 18,
              color: palette.secondaryText,
            ),
          ],
        ),
      ),
    );
  }
}
