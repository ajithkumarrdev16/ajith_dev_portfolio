import 'package:flutter/material.dart';

import '../../../../core/config/portfolio_config.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';
import '../../../../core/widgets/tech_tag.dart';

/// Clean editorial skill category row group with uppercase heading and compact tags.
class SkillEditorialGroup extends StatelessWidget {
  const SkillEditorialGroup({
    super.key,
    required this.category,
  });

  final SkillCategoryConfig category;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;

          final header = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                category.icon,
                size: 17,
                color: palette.secondaryText,
              ),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  category.title,
                  style: AppTypography.label(
                    color: palette.primaryText,
                    size: 12,
                    weight: FontWeight.w600,
                    letterSpacing: 1.3,
                  ),
                ),
              ),
            ],
          );

          final tags = Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final skill in category.skills)
                TechTag(
                  label: skill,
                  highlighted: category.highlightedSkills.contains(skill),
                  icon: _iconForSkill(skill),
                ),
            ],
          );

          if (!isWide) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                header,
                const SizedBox(height: AppSpacing.sm),
                tags,
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 230, child: header),
              const SizedBox(width: AppSpacing.lg),
              Expanded(child: tags),
            ],
          );
        },
      ),
    );
  }

  IconData? _iconForSkill(String skill) {
    final lower = skill.toLowerCase();
    if (lower == 'flutter') return Icons.flutter_dash_outlined;
    if (lower == 'android') return Icons.android_outlined;
    if (lower == 'ios' || lower == 'xcode' || lower == 'testflight') {
      return Icons.phone_iphone_outlined;
    }
    if (lower.contains('firebase') || lower == 'firestore') {
      return Icons.local_fire_department_outlined;
    }
    if (lower.contains('maps') || lower.contains('places')) {
      return Icons.location_on_outlined;
    }
    if (lower == 'git' || lower == 'github' || lower == 'gitlab') {
      return Icons.merge_type_outlined;
    }
    return null;
  }
}
