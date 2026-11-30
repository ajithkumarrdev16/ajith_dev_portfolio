import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../constants/app_durations.dart';
import '../extensions/context_extensions.dart';
import '../theme/app_colors.dart';

/// Lifecycle-aware background media layer displaying a muted looping MP4 asset
/// with an immediate static image backdrop and graceful fallback on error or
/// reduced-motion environments.
class CinematicBackgroundMedia extends StatefulWidget {
  const CinematicBackgroundMedia({
    super.key,
    required this.fallbackImageAssetPath,
    this.videoAssetPath,
    this.enableVideo = true,
    this.enableSubtleMotionFallback = false,
    this.showEditorialScrim = true,
    this.child,
  });

  final String fallbackImageAssetPath;
  final String? videoAssetPath;
  final bool enableVideo;
  final bool enableSubtleMotionFallback;
  final bool showEditorialScrim;
  final Widget? child;

  @override
  State<CinematicBackgroundMedia> createState() =>
      _CinematicBackgroundMediaState();
}

class _CinematicBackgroundMediaState extends State<CinematicBackgroundMedia>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  VideoPlayerController? _videoController;
  AnimationController? _subtleMotionController;
  bool _isVideoReady = false;
  bool _hasVideoFailed = false;
  bool _didInitForContext = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitForContext) {
      _didInitForContext = true;
      _setupMedia();
    }
  }

  @override
  void didUpdateWidget(covariant CinematicBackgroundMedia oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoAssetPath != widget.videoAssetPath ||
        oldWidget.enableVideo != widget.enableVideo ||
        oldWidget.enableSubtleMotionFallback !=
            widget.enableSubtleMotionFallback) {
      _disposeVideoController();
      _disposeMotionController();
      _setupMedia();
    }
  }

  Future<void> _setupMedia() async {
    final reducedMotion = context.prefersReducedMotion;

    if (widget.enableSubtleMotionFallback &&
        !reducedMotion &&
        _subtleMotionController == null) {
      _subtleMotionController = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 12),
      )..repeat(reverse: true);
    }

    final path = widget.videoAssetPath?.trim();
    final supportsPlatformVideo =
        kIsWeb ||
        defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;

    if (!widget.enableVideo ||
        reducedMotion ||
        !supportsPlatformVideo ||
        path == null ||
        path.isEmpty) {
      return;
    }

    try {
      final controller = VideoPlayerController.asset(
        path,
        videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
      );
      _videoController = controller;
      controller.addListener(_handleVideoTick);

      await controller.initialize();
      if (!mounted || _videoController != controller) {
        await controller.dispose();
        return;
      }

      await controller.setVolume(0.0);
      await controller.setLooping(true);
      await controller.play();

      if (mounted) {
        setState(() {
          _isVideoReady = controller.value.isInitialized;
          _hasVideoFailed = controller.value.hasError;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isVideoReady = false;
          _hasVideoFailed = true;
        });
      }
      await _disposeVideoController();
    }
  }

  void _handleVideoTick() {
    final controller = _videoController;
    if (controller == null || !mounted) return;
    if (controller.value.hasError && !_hasVideoFailed) {
      setState(() {
        _hasVideoFailed = true;
        _isVideoReady = false;
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _videoController;
    if (controller == null || !controller.value.isInitialized) return;

    switch (state) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        if (controller.value.isPlaying) {
          controller.pause();
        }
      case AppLifecycleState.resumed:
        if (mounted &&
            !context.prefersReducedMotion &&
            !_hasVideoFailed &&
            !controller.value.isPlaying) {
          controller.play();
        }
    }
  }

  Future<void> _disposeVideoController() async {
    final controller = _videoController;
    _videoController = null;
    _isVideoReady = false;
    if (controller != null) {
      controller.removeListener(_handleVideoTick);
      await controller.dispose();
    }
  }

  void _disposeMotionController() {
    _subtleMotionController?.dispose();
    _subtleMotionController = null;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _disposeMotionController();
    final controller = _videoController;
    _videoController = null;
    if (controller != null) {
      controller.removeListener(_handleVideoTick);
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final showVideo = _isVideoReady &&
        !_hasVideoFailed &&
        _videoController != null &&
        _videoController!.value.isInitialized &&
        _videoController!.value.size.width > 0 &&
        _videoController!.value.size.height > 0;

    return Stack(
      fit: StackFit.expand,
      children: [
        // 1. Static fallback layer renders immediately without blocking frame 1
        RepaintBoundary(
          child: _buildFallbackImage(),
        ),

        // 2. Smoothly fades in looping muted MP4 once initialized
        if (showVideo)
          RepaintBoundary(
            child: AnimatedOpacity(
              opacity: 1.0,
              duration: AppDurations.medium,
              child: ClipRect(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _videoController!.value.size.width,
                    height: _videoController!.value.size.height,
                    child: VideoPlayer(_videoController!),
                  ),
                ),
              ),
            ),
          ),

        // 3. Dark editorial scrim preserving crisp contrast for foreground text
        if (widget.showEditorialScrim)
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xA6242424),
                  Color(0x88242424),
                  Color(0xD6242424),
                ],
              ),
            ),
          ),

        if (widget.child != null) widget.child!,
      ],
    );
  }

  Widget _buildFallbackImage() {
    final image = Image.asset(
      widget.fallbackImageAssetPath,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, _, _) => const ColoredBox(
        color: AppColors.darkSectionBackground,
      ),
    );

    if (_subtleMotionController == null) {
      return image;
    }

    return AnimatedBuilder(
      animation: _subtleMotionController!,
      builder: (context, child) {
        final scale = 1.0 + 0.04 * _subtleMotionController!.value;
        return ClipRect(
          child: Transform.scale(
            scale: scale,
            child: child,
          ),
        );
      },
      child: image,
    );
  }
}
