import 'package:equatable/equatable.dart';

import '../../../../core/config/portfolio_config.dart';

/// Immutable state for technical skill filtering and search.
class SkillsState extends Equatable {
  const SkillsState({
    required this.categories,
    required this.selectedCategoryId,
    required this.query,
  });

  final List<SkillCategoryConfig> categories;
  final String selectedCategoryId;
  final String query;

  /// Categories filtered by active pill and optional search query.
  List<SkillCategoryConfig> get visibleCategories {
    final normalizedQuery = query.trim().toLowerCase();
    return categories
        .where(
          (category) =>
              selectedCategoryId == 'all' || category.id == selectedCategoryId,
        )
        .map((category) {
          if (normalizedQuery.isEmpty) return category;
          final matchingSkills = category.skills
              .where((skill) => skill.toLowerCase().contains(normalizedQuery))
              .toList();
          if (matchingSkills.isEmpty &&
              !category.title.toLowerCase().contains(normalizedQuery)) {
            return null;
          }
          return SkillCategoryConfig(
            id: category.id,
            title: category.title,
            icon: category.icon,
            skills: matchingSkills.isEmpty ? category.skills : matchingSkills,
            highlightedSkills: category.highlightedSkills,
          );
        })
        .whereType<SkillCategoryConfig>()
        .toList();
  }

  @override
  List<Object?> get props => [categories, selectedCategoryId, query];
}
