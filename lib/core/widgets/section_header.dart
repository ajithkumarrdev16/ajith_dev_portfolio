import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../extensions/context_extensions.dart';
import '../typography/app_typography.dart';

/// Editorial section heading featuring uppercase Inter eyebrow and Playfair Display title.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    this.eyebrow,
    required this.title,
    this.subtitle,
  });

  final String? eyebrow;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (eyebrow != null && eyebrow!.trim().isNotEmpty) ...[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 20,
                height: 1.5,
                color: palette.primaryAccent,
              ),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  eyebrow!.toUpperCase(),
                  style: AppTypography.label(
                    color: palette.primaryAccent,
                    size: 11,
                    weight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        Text(
          title,
          style: context.textTheme.displaySmall,
        ),
        if (subtitle != null && subtitle!.trim().isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            subtitle!,
            style: context.textTheme.bodyLarge,
          ),
        ],
      ],
    );
  }
}
