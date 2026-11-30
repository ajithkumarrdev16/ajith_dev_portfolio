import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_projects_usecase.dart';
import 'projects_state.dart';

/// Manages loading and industry filtering of selected projects.
class ProjectsCubit extends Cubit<ProjectsState> {
  ProjectsCubit({required this._getProjectsUseCase})
      : super(const ProjectsState(isLoading: true));

  final GetProjectsUseCase _getProjectsUseCase;

  Future<void> loadProjects() async {
    emit(state.copyWith(isLoading: true));
    try {
      final items = await _getProjectsUseCase();
      emit(state.copyWith(projects: items, isLoading: false));
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Unable to load projects right now.',
        ),
      );
    }
  }

  void selectIndustry(String industry) {
    if (state.selectedIndustry == industry) return;
    emit(state.copyWith(selectedIndustry: industry));
  }
}
