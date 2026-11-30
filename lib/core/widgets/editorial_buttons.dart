import 'package:flutter/material.dart';

import '../constants/app_durations.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';
import '../extensions/context_extensions.dart';

/// Tactile press-scale wrapper respecting reduced motion preferences.
class EditorialScale extends StatefulWidget {
  const EditorialScale({
    super.key,
    required this.child,
    required this.onTap,
  });

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<EditorialScale> createState() => _EditorialScaleState();
}

class _EditorialScaleState extends State<EditorialScale> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scale =
        _pressed && !context.prefersReducedMotion ? 0.98 : 1.0;

    return GestureDetector(
      onTapDown: widget.onTap == null
          ? null
          : (_) => setState(() => _pressed = true),
      onTapUp: widget.onTap == null
          ? null
          : (_) => setState(() => _pressed = false),
      onTapCancel:
          widget.onTap == null ? null : () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: scale,
        duration: AppDurations.fast,
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// Primary editorial button (Terracotta on Ivory, or warm Ivory on dark hero).
class EditorialPrimaryButton extends StatefulWidget {
  const EditorialPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.onDarkSurface = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool onDarkSurface;

  @override
  State<EditorialPrimaryButton> createState() => _EditorialPrimaryButtonState();
}

class _EditorialPrimaryButtonState extends State<EditorialPrimaryButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final enabled = !widget.isLoading && widget.onPressed != null;
    final baseColor = palette.primaryAccent;
    final bgColor = _hovered && enabled ? palette.secondaryAccent : baseColor;

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: enabled ? (_) => setState(() => _hovered = true) : null,
      onExit: enabled ? (_) => setState(() => _hovered = false) : null,
      child: EditorialScale(
        onTap: widget.isLoading ? null : widget.onPressed,
        child: AnimatedContainer(
          duration: AppDurations.fast,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            border: Border.all(color: bgColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.isLoading) ...[
                const SizedBox(
                  width: 15,
                  height: 15,
                  child: CircularProgressIndicator(
                    strokeWidth: 1.8,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (!widget.isLoading && widget.icon != null) ...[
                const SizedBox(width: AppSpacing.xs),
                Icon(widget.icon, size: 17, color: Colors.white),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Secondary transparent editorial button with subtle hairline border.
class EditorialSecondaryButton extends StatefulWidget {
  const EditorialSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.onDarkSurface = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool onDarkSurface;

  @override
  State<EditorialSecondaryButton> createState() =>
      _EditorialSecondaryButtonState();
}

class _EditorialSecondaryButtonState extends State<EditorialSecondaryButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final enabled = widget.onPressed != null;

    final fgColor =
        widget.onDarkSurface ? palette.darkText : palette.primaryText;
    final borderColor = widget.onDarkSurface
        ? palette.darkText.withValues(alpha: _hovered ? 0.85 : 0.45)
        : (_hovered ? palette.primaryAccent : palette.border);
    final fillColor = _hovered
        ? (widget.onDarkSurface
            ? palette.darkText.withValues(alpha: 0.12)
            : palette.secondaryBackground)
        : Colors.transparent;

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: enabled ? (_) => setState(() => _hovered = true) : null,
      onExit: enabled ? (_) => setState(() => _hovered = false) : null,
      child: EditorialScale(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: AppDurations.fast,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 17, color: fgColor),
                const SizedBox(width: AppSpacing.xs),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: fgColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
