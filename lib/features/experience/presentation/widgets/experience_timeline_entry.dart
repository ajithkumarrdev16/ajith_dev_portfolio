import 'package:flutter/material.dart';

import '../../../../core/config/portfolio_config.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';

/// Expandable vertical editorial timeline item with Terracotta current-role accent.
class ExperienceTimelineEntry extends StatefulWidget {
  const ExperienceTimelineEntry({
    super.key,
    required this.experience,
    required this.isLast,
  });

  final ExperienceConfig experience;
  final bool isLast;

  @override
  State<ExperienceTimelineEntry> createState() =>
      _ExperienceTimelineEntryState();
}

class _ExperienceTimelineEntryState extends State<ExperienceTimelineEntry> {
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = true;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final exp = widget.experience;
    final markerColor =
        exp.isCurrent ? palette.primaryAccent : palette.primaryText;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Thin connecting vertical timeline rail
          SizedBox(
            width: 24,
            child: Column(
              children: [
                const SizedBox(height: 18),
                Container(
                  width: exp.isCurrent ? 12 : 9,
                  height: exp.isCurrent ? 12 : 9,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: exp.isCurrent ? markerColor : palette.background,
                    border: Border.all(
                      color: markerColor,
                      width: 1.8,
                    ),
                  ),
                ),
                if (!widget.isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      color: palette.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),

          // Editorial Role Card
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: widget.isLast ? 0 : AppSpacing.lg,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: palette.card,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(
                    color: exp.isCurrent
                        ? palette.primaryAccent.withValues(alpha: 0.65)
                        : palette.border,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () => setState(() => _expanded = !_expanded),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    exp.period.toUpperCase(),
                                    style: AppTypography.label(
                                      color: exp.isCurrent
                                          ? palette.primaryAccent
                                          : palette.mutedText,
                                      size: 11,
                                      letterSpacing: 1.1,
                                    ),
                                  ),
                                ),
                                if (exp.isCurrent) ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: palette.primaryAccent
                                          .withValues(alpha: 0.10),
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.xs,
                                      ),
                                    ),
                                    child: Text(
                                      'CURRENT',
                                      style: AppTypography.label(
                                        color: palette.primaryAccent,
                                        size: 10,
                                        weight: FontWeight.w600,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                ],
                                Icon(
                                  _expanded
                                      ? Icons.keyboard_arrow_up_rounded
                                      : Icons.keyboard_arrow_down_rounded,
                                  size: 20,
                                  color: palette.secondaryText,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              exp.company,
                              style: context.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              exp.role,
                              style: context.textTheme.titleSmall?.copyWith(
                                color: exp.isCurrent
                                    ? palette.primaryAccent
                                    : palette.secondaryText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    AnimatedSize(
                      duration: context.prefersReducedMotion
                          ? Duration.zero
                          : AppDurations.fast,
                      curve: Curves.easeOutCubic,
                      child: _expanded
                          ? Padding(
                              padding: const EdgeInsets.fromLTRB(
                                AppSpacing.md,
                                0,
                                AppSpacing.md,
                                AppSpacing.md,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Divider(color: palette.border),
                                  const SizedBox(height: AppSpacing.sm),
                                  for (int i = 0;
                                      i < exp.responsibilities.length;
                                      i++) ...[
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 8),
                                          child: Container(
                                            width: 5,
                                            height: 5,
                                            decoration: BoxDecoration(
                                              color: exp.isCurrent
                                                  ? palette.primaryAccent
                                                  : palette.secondaryText,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: AppSpacing.sm),
                                        Expanded(
                                          child: Text(
                                            exp.responsibilities[i],
                                            style: context.textTheme.bodyMedium
                                                ?.copyWith(
                                              color: palette.primaryText,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (i < exp.responsibilities.length - 1)
                                      const SizedBox(height: 6),
                                  ],
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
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
