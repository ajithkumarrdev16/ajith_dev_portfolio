import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

/// Use case retrieving all configured portfolio projects.
class GetProjectsUseCase {
  const GetProjectsUseCase(this._repository);

  final ProjectRepository _repository;

  Future<List<ProjectEntity>> call() => _repository.getProjects();
}
