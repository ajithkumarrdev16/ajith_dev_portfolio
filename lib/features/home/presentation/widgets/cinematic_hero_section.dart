import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/animations/editorial_reveal.dart';
import '../../../../core/config/portfolio_config.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/cinematic_background_media.dart';
import '../../../../core/widgets/editorial_buttons.dart';
import 'scroll_cue_indicator.dart';

/// Full-screen edge-to-edge cinematic hero featuring background video & image fallback.
class CinematicHeroSection extends StatelessWidget {
  const CinematicHeroSection({
    super.key,
    required this.onScrollDown,
    this.enableVideo = true,
  });

  final VoidCallback onScrollDown;
  final bool enableVideo;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    const profile = PortfolioConfig.profile;
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final minHeroHeight = (viewportHeight - 122).clamp(520.0, 820.0);
    final isCompact = Responsive.isCompactPhone(context);
    final horizontalPadding = Responsive.horizontalPadding(context);

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: minHeroHeight),
      child: Stack(
        children: [
          Positioned.fill(
            child: CinematicBackgroundMedia(
              fallbackImageAssetPath: profile.heroFallbackImageAssetPath,
              videoAssetPath: profile.heroVideoAssetPath,
              enableVideo: enableVideo,
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: minHeroHeight),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                isCompact ? AppSpacing.lg : AppSpacing.xl,
                horizontalPadding,
                AppSpacing.lg,
              ),
              child: ResponsiveContentBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    // Top metadata tag
                    EditorialReveal(
                      delay: const Duration(milliseconds: 60),
                      child: Row(
                        children: [
                          Container(
                            width: 24,
                            height: 1.5,
                            color: palette.primaryAccent,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            "HELLO, I'M",
                            style: AppTypography.label(
                              color: palette.darkText.withValues(alpha: 0.9),
                              size: 11.5,
                              letterSpacing: 2.0,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: isCompact ? AppSpacing.lg : AppSpacing.xl),

                    // Center hero narrative
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EditorialReveal(
                          delay: const Duration(milliseconds: 140),
                          child: Text(
                            profile.displayName,
                            style: context.textTheme.displayLarge?.copyWith(
                              color: palette.darkText,
                              fontSize: isCompact ? 34 : 46,
                              height: 1.06,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        EditorialReveal(
                          delay: const Duration(milliseconds: 210),
                          child: Text(
                            profile.heroSubtitle,
                            style: context.textTheme.headlineSmall?.copyWith(
                              color: palette.primaryAccent,
                              fontSize: isCompact ? 17.5 : 22,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        EditorialReveal(
                          delay: const Duration(milliseconds: 280),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 560),
                            child: Text(
                              profile.heroIntro,
                              style: context.textTheme.bodyLarge?.copyWith(
                                color: palette.darkText.withValues(alpha: 0.88),
                                fontSize: isCompact ? 14.5 : 15.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        EditorialReveal(
                          delay: const Duration(milliseconds: 350),
                          child: Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.sm,
                            children: [
                              EditorialPrimaryButton(
                                label: 'Explore My Work',
                                icon: Icons.arrow_forward_rounded,
                                onDarkSurface: true,
                                onPressed: () => context.go('/projects'),
                              ),
                              EditorialSecondaryButton(
                                label: "Let's Connect",
                                onDarkSurface: true,
                                onPressed: () => context.go('/contact'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: isCompact ? AppSpacing.lg : AppSpacing.xl),

                    // Footer editorial metadata & scroll indicator
                    EditorialReveal(
                      delay: AppDurations.medium,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(
                            color: palette.darkText.withValues(alpha: 0.22),
                            height: 1,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: Wrap(
                                  spacing: AppSpacing.sm,
                                  runSpacing: 4,
                                  children: [
                                    Text(
                                      profile.experienceLabel,
                                      style: AppTypography.label(
                                        color: palette.darkText.withValues(
                                          alpha: 0.85,
                                        ),
                                        size: 10.5,
                                        letterSpacing: 1.3,
                                      ),
                                    ),
                                    Text(
                                      '•',
                                      style: TextStyle(
                                        color: palette.primaryAccent,
                                      ),
                                    ),
                                    Text(
                                      profile.locationUpper,
                                      style: AppTypography.label(
                                        color: palette.darkText.withValues(
                                          alpha: 0.85,
                                        ),
                                        size: 10.5,
                                        letterSpacing: 1.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ScrollCueIndicator(onTap: onScrollDown),
                            ],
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
