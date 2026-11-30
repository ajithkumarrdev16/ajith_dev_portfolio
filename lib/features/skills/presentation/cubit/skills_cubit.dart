import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/config/portfolio_config.dart';
import 'skills_state.dart';

/// Manages category selection and instant search across technical skills.
class SkillsCubit extends Cubit<SkillsState> {
  SkillsCubit({
    List<SkillCategoryConfig> categories = PortfolioConfig.skillCategories,
  }) : super(
          SkillsState(
            categories: categories,
            selectedCategoryId: 'all',
            query: '',
          ),
        );

  void selectCategory(String categoryId) {
    if (state.selectedCategoryId == categoryId) return;
    emit(
      SkillsState(
        categories: state.categories,
        selectedCategoryId: categoryId,
        query: state.query,
      ),
    );
  }

  void updateQuery(String query) {
    if (state.query == query) return;
    emit(
      SkillsState(
        categories: state.categories,
        selectedCategoryId: state.selectedCategoryId,
        query: query,
      ),
    );
  }
}
