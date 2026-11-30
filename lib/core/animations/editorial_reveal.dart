import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../constants/app_durations.dart';
import '../extensions/context_extensions.dart';

/// Lightweight, reduced-motion-aware editorial fade and slide entrance.
class EditorialReveal extends StatelessWidget {
  const EditorialReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = AppDurations.slow,
    this.offsetY = 18.0,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;

  @override
  Widget build(BuildContext context) {
    if (context.prefersReducedMotion) {
      return child;
    }

    return child
        .animate(delay: delay)
        .fadeIn(duration: duration, curve: Curves.easeOutCubic)
        .moveY(
          begin: offsetY,
          end: 0,
          duration: duration,
          curve: Curves.easeOutCubic,
        );
  }
}

/// Editorial kinetic number counter respecting reduced-motion accessibility.
class AnimatedEditorialCounter extends StatelessWidget {
  const AnimatedEditorialCounter({
    super.key,
    required this.target,
    this.suffix = '',
    this.style,
    this.duration = AppDurations.counter,
  });

  final int target;
  final String suffix;
  final TextStyle? style;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    if (context.prefersReducedMotion) {
      return Text('$target$suffix', style: style);
    }

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: target.toDouble()),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return Text('${value.round()}$suffix', style: style);
      },
    );
  }
}
