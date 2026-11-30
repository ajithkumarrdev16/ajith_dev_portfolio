import 'package:flutter/material.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/cinematic_background_media.dart';
import '../../domain/entities/project_entity.dart';

/// Large editorial project visual frame supporting optional subtle motion or video.
class ProjectMediaFrame extends StatelessWidget {
  const ProjectMediaFrame({
    super.key,
    required this.project,
    this.aspectRatio = 16 / 10,
    this.enableVideo = false,
  });

  final ProjectEntity project;
  final double aspectRatio;
  final bool enableVideo;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Hero(
      tag: 'project_image_${project.id}',
      child: Container(
        decoration: BoxDecoration(
          color: palette.secondaryBackground,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: palette.border),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.sm - 1),
          child: AspectRatio(
            aspectRatio: aspectRatio,
            child: CinematicBackgroundMedia(
              fallbackImageAssetPath: project.imageAssetPath,
              videoAssetPath:
                  enableVideo ? project.backgroundVideoAssetPath : null,
              enableVideo:
                  enableVideo && project.backgroundVideoAssetPath != null,
              enableSubtleMotionFallback: project.enableSubtleMotionBackdrop,
              showEditorialScrim: false,
            ),
          ),
        ),
      ),
    );
  }
}
