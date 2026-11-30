import '../entities/project_entity.dart';

/// Repository contract for fetching portfolio projects.
abstract interface class ProjectRepository {
  Future<List<ProjectEntity>> getProjects();
}
