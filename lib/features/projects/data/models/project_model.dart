import '../../../../core/config/portfolio_config.dart';
import '../../domain/entities/project_entity.dart';

/// Data transfer model mapping [ProjectConfig] into [ProjectEntity].
class ProjectModel extends ProjectEntity {
  const ProjectModel({
    required super.id,
    required super.numberLabel,
    required super.title,
    required super.subtitle,
    required super.industry,
    required super.description,
    required super.contributions,
    required super.technologies,
    required super.imageAssetPath,
    super.backgroundVideoAssetPath,
    super.enableSubtleMotionBackdrop,
    super.playStoreUrl,
    super.appStoreUrl,
  });

  factory ProjectModel.fromConfig(ProjectConfig config) {
    return ProjectModel(
      id: config.id,
      numberLabel: config.numberLabel,
      title: config.title,
      subtitle: config.subtitle,
      industry: config.industry,
      description: config.description,
      contributions: config.contributions,
      technologies: config.technologies,
      imageAssetPath: config.imageAssetPath,
      backgroundVideoAssetPath: config.backgroundVideoAssetPath,
      enableSubtleMotionBackdrop: config.enableSubtleMotionBackdrop,
      playStoreUrl: config.playStoreUrl,
      appStoreUrl: config.appStoreUrl,
    );
  }
}
