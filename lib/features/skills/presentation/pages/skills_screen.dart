import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/animations/editorial_reveal.dart';
import '../../../../core/config/portfolio_config.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/editorial_divider.dart';
import '../../../../core/widgets/section_header.dart';
import '../cubit/skills_cubit.dart';
import '../cubit/skills_state.dart';
import '../widgets/skill_editorial_group.dart';

/// Editorial "Tools of my craft." technical capabilities screen.
class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final horizontalPadding = Responsive.horizontalPadding(context);

    return BlocBuilder<SkillsCubit, SkillsState>(
      builder: (context, state) {
        final visible = state.visibleCategories;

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
                    eyebrow: 'CAPABILITIES',
                    title: 'Tools of my craft.',
                    subtitle:
                        'Core frameworks, architectures, backend integrations, and release tooling used across production mobile apps.',
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Subtle filter input
                EditorialReveal(
                  delay: AppDurations.staggerDelay,
                  child: TextField(
                    controller: _searchController,
                    onChanged: context.read<SkillsCubit>().updateQuery,
                    decoration: InputDecoration(
                      hintText: 'Filter tools or technologies...',
                      prefixIcon: const Icon(Icons.search_rounded, size: 19),
                      suffixIcon: state.query.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                context.read<SkillsCubit>().updateQuery('');
                              },
                              icon: const Icon(Icons.close_rounded, size: 18),
                            )
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),

                // Category filter row
                EditorialReveal(
                  delay: AppDurations.staggerDelay * 2,
                  child: SizedBox(
                    height: 36,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      children: [
                        _SkillFilterChip(
                          label: 'ALL',
                          selected: state.selectedCategoryId == 'all',
                          onTap: () =>
                              context.read<SkillsCubit>().selectCategory('all'),
                        ),
                        for (final cat in PortfolioConfig.skillCategories) ...[
                          const SizedBox(width: AppSpacing.xs),
                          _SkillFilterChip(
                            label: cat.title,
                            selected: state.selectedCategoryId == cat.id,
                            onTap: () =>
                                context.read<SkillsCubit>().selectCategory(cat.id),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                const EditorialDivider(),

                if (visible.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
                    child: Text(
                      'No matching technologies found for "${state.query}".',
                      style: context.textTheme.bodyMedium,
                    ),
                  )
                else
                  Column(
                    children: [
                      for (int i = 0; i < visible.length; i++) ...[
                        EditorialReveal(
                          key: ValueKey('${visible[i].id}_${state.query}'),
                          delay: Duration(milliseconds: 45 * i),
                          child: SkillEditorialGroup(category: visible[i]),
                        ),
                        if (i < visible.length - 1) const EditorialDivider(),
                      ],
                    ],
                  ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Highlighted in terracotta: primary daily stack.',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: palette.mutedText,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SkillFilterChip extends StatelessWidget {
  const _SkillFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? palette.primaryAccent : palette.card,
          borderRadius: BorderRadius.circular(AppRadius.xs),
          border: Border.all(
            color: selected ? palette.primaryAccent : palette.border,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.label(
            color: selected ? Colors.white : palette.secondaryText,
            size: 10.5,
            weight: FontWeight.w500,
            letterSpacing: 0.9,
          ),
        ),
      ),
    );
  }
}
