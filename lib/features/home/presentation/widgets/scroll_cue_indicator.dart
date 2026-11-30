import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/typography/app_typography.dart';

/// Minimal editorial scroll cue respecting reduced-motion settings.
class ScrollCueIndicator extends StatefulWidget {
  const ScrollCueIndicator({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  State<ScrollCueIndicator> createState() => _ScrollCueIndicatorState();
}

class _ScrollCueIndicatorState extends State<ScrollCueIndicator>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reducedMotion = context.prefersReducedMotion;
    if (reducedMotion) {
      _controller?.dispose();
      _controller = null;
    } else {
      _controller ??= AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1400),
      )..repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'SCROLL',
              style: AppTypography.label(
                color: palette.darkText.withValues(alpha: 0.78),
                size: 10.5,
                letterSpacing: 1.8,
              ),
            ),
            const SizedBox(width: 8),
            if (_controller != null)
              AnimatedBuilder(
                animation: _controller!,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _controller!.value * 4.0),
                    child: child,
                  );
                },
                child: Icon(
                  Icons.south_rounded,
                  size: 15,
                  color: palette.primaryAccent,
                ),
              )
            else
              Icon(
                Icons.south_rounded,
                size: 15,
                color: palette.primaryAccent,
              ),
          ],
        ),
      ),
    );
  }
}
