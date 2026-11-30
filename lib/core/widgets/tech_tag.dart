import 'package:flutter/material.dart';

import '../constants/app_radius.dart';
import '../extensions/context_extensions.dart';
import '../typography/app_typography.dart';

/// Minimal bordered technology tag with optional subtle Terracotta emphasis.
class TechTag extends StatelessWidget {
  const TechTag({
    super.key,
    required this.label,
    this.highlighted = false,
    this.icon,
  });

  final String label;
  final bool highlighted;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: highlighted
            ? palette.primaryAccent.withValues(alpha: 0.09)
            : palette.card,
        borderRadius: BorderRadius.circular(AppRadius.xs),
        border: Border.all(
          color: highlighted
              ? palette.primaryAccent.withValues(alpha: 0.55)
              : palette.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 13,
              color: highlighted ? palette.primaryAccent : palette.secondaryText,
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: AppTypography.label(
              color: highlighted ? palette.secondaryAccent : palette.primaryText,
              size: 12,
              weight: FontWeight.w500,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}
