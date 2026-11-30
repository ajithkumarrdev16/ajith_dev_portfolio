import '../../../../core/config/portfolio_config.dart';
import '../models/project_model.dart';

/// Local data source reading projects from [PortfolioConfig].
abstract interface class ProjectLocalDataSource {
  Future<List<ProjectModel>> fetchProjects();
}

class ProjectLocalDataSourceImpl implements ProjectLocalDataSource {
  const ProjectLocalDataSourceImpl();

  @override
  Future<List<ProjectModel>> fetchProjects() async {
    return PortfolioConfig.projects
        .map(ProjectModel.fromConfig)
        .toList(growable: false);
  }
}
