import 'package:flutter/material.dart';

import '../../../../core/animations/editorial_reveal.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';

/// Typographic editorial statistic display without colorful card fills.
class TypographicStat extends StatelessWidget {
  const TypographicStat.numeric({
    super.key,
    required this.target,
    required this.suffix,
    required this.label,
  }) : textValue = null;

  const TypographicStat.label({
    super.key,
    required String value,
    required this.label,
  })  : target = null,
        suffix = '',
        textValue = value;

  final int? target;
  final String suffix;
  final String? textValue;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final valueStyle = context.textTheme.displaySmall?.copyWith(
      color: palette.primaryText,
      fontSize: 30,
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: palette.border, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (target != null)
            AnimatedEditorialCounter(
              target: target!,
              suffix: suffix,
              style: valueStyle,
            )
          else
            Text(
              textValue ?? '',
              style: valueStyle?.copyWith(fontSize: 22),
            ),
          const SizedBox(height: 6),
          Text(
            label.toUpperCase(),
            style: AppTypography.label(
              color: palette.secondaryText,
              size: 11,
              letterSpacing: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}
