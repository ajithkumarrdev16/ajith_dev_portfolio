import '../../domain/entities/project_entity.dart';
import '../../domain/repositories/project_repository.dart';
import '../datasources/project_local_datasource.dart';

/// Repository implementation delegating to [ProjectLocalDataSource].
class ProjectRepositoryImpl implements ProjectRepository {
  const ProjectRepositoryImpl(this._localDataSource);

  final ProjectLocalDataSource _localDataSource;

  @override
  Future<List<ProjectEntity>> getProjects() {
    return _localDataSource.fetchProjects();
  }
}
