import 'package:equatable/equatable.dart';

import '../../domain/entities/project_entity.dart';

/// Immutable state for Selected Projects showcase.
class ProjectsState extends Equatable {
  const ProjectsState({
    this.projects = const [],
    this.selectedIndustry = 'All',
    this.isLoading = false,
    this.errorMessage,
  });

  final List<ProjectEntity> projects;
  final String selectedIndustry;
  final bool isLoading;
  final String? errorMessage;

  List<String> get industries {
    final unique = <String>{'All'};
    for (final project in projects) {
      unique.add(project.industry);
    }
    return unique.toList(growable: false);
  }

  List<ProjectEntity> get filteredProjects {
    if (selectedIndustry == 'All') return projects;
    return projects
        .where((project) => project.industry == selectedIndustry)
        .toList(growable: false);
  }

  ProjectsState copyWith({
    List<ProjectEntity>? projects,
    String? selectedIndustry,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ProjectsState(
      projects: projects ?? this.projects,
      selectedIndustry: selectedIndustry ?? this.selectedIndustry,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        projects,
        selectedIndustry,
        isLoading,
        errorMessage,
      ];
}
