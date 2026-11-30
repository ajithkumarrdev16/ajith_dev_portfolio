import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/animations/editorial_reveal.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/section_header.dart';
import '../cubit/projects_cubit.dart';
import '../cubit/projects_state.dart';
import '../widgets/project_showcase_card.dart';

/// Selected Projects showcase screen (01–05) in Ivory Editorial style.
class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final horizontalPadding = Responsive.horizontalPadding(context);

    return BlocBuilder<ProjectsCubit, ProjectsState>(
      builder: (context, state) {
        final filtered = state.filteredProjects;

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
                    eyebrow: 'SELECTED WORK / 2023 – PRESENT',
                    title: 'Projects built with purpose.',
                    subtitle:
                        'Production mobile applications crafted across gold & jewellery, rental marketplaces, healthcare, food delivery, and workplace cafeteria platforms.',
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                if (state.industries.length > 1) ...[
                  EditorialReveal(
                    delay: AppDurations.staggerDelay,
                    child: SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: state.industries.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(width: AppSpacing.xs),
                        itemBuilder: (context, index) {
                          final industry = state.industries[index];
                          final selected = state.selectedIndustry == industry;
                          return GestureDetector(
                            onTap: () => context
                                .read<ProjectsCubit>()
                                .selectIndustry(industry),
                            child: AnimatedContainer(
                              duration: AppDurations.fast,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? palette.primaryAccent
                                    : palette.card,
                                borderRadius:
                                    BorderRadius.circular(AppRadius.xs),
                                border: Border.all(
                                  color: selected
                                      ? palette.primaryAccent
                                      : palette.border,
                                ),
                              ),
                              child: Text(
                                industry.toUpperCase(),
                                style: AppTypography.label(
                                  color: selected
                                      ? Colors.white
                                      : palette.secondaryText,
                                  size: 10.5,
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],

                if (state.isLoading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.xxl),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth >= 680) {
                        final cardWidth =
                            (constraints.maxWidth - AppSpacing.lg) / 2;
                        return Wrap(
                          spacing: AppSpacing.lg,
                          runSpacing: AppSpacing.lg,
                          children: [
                            for (int i = 0; i < filtered.length; i++)
                              SizedBox(
                                width: cardWidth,
                                child: EditorialReveal(
                                  key: ValueKey(filtered[i].id),
                                  delay: Duration(milliseconds: 65 * i),
                                  child: ProjectShowcaseCard(
                                    project: filtered[i],
                                    onViewDetails: () => context.push(
                                      '/projects/${filtered[i].id}',
                                      extra: filtered[i],
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      }

                      return Column(
                        children: [
                          for (int i = 0; i < filtered.length; i++) ...[
                            EditorialReveal(
                              key: ValueKey(filtered[i].id),
                              delay: Duration(milliseconds: 65 * i),
                              child: ProjectShowcaseCard(
                                project: filtered[i],
                                onViewDetails: () => context.push(
                                  '/projects/${filtered[i].id}',
                                  extra: filtered[i],
                                ),
                              ),
                            ),
                            if (i < filtered.length - 1)
                              const SizedBox(height: AppSpacing.lg),
                          ],
                        ],
                      );
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
