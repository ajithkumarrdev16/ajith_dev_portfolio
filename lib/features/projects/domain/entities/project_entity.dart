import 'package:equatable/equatable.dart';

/// Domain entity representing an editorial portfolio project case study.
class ProjectEntity extends Equatable {
  const ProjectEntity({
    required this.id,
    required this.numberLabel,
    required this.title,
    required this.subtitle,
    required this.industry,
    required this.description,
    required this.contributions,
    required this.technologies,
    required this.imageAssetPath,
    this.backgroundVideoAssetPath,
    this.enableSubtleMotionBackdrop = false,
    this.playStoreUrl,
    this.appStoreUrl,
  });

  final String id;
  final String numberLabel;
  final String title;
  final String subtitle;
  final String industry;
  final String description;
  final List<String> contributions;
  final List<String> technologies;
  final String imageAssetPath;
  final String? backgroundVideoAssetPath;
  final bool enableSubtleMotionBackdrop;
  final String? playStoreUrl;
  final String? appStoreUrl;

  bool get hasStoreLinks =>
      (playStoreUrl != null && playStoreUrl!.trim().isNotEmpty) ||
      (appStoreUrl != null && appStoreUrl!.trim().isNotEmpty);

  @override
  List<Object?> get props => [
        id,
        numberLabel,
        title,
        subtitle,
        industry,
        description,
        contributions,
        technologies,
        imageAssetPath,
        backgroundVideoAssetPath,
        enableSubtleMotionBackdrop,
        playStoreUrl,
        appStoreUrl,
      ];
}
