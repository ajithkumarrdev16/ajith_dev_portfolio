import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';

/// Responsive screen size helpers across compact phones, phones, and tablets.
abstract final class Responsive {
  static bool isCompactPhone(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 380;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 680;

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) return AppSpacing.xl;
    if (width >= 600) return AppSpacing.lg;
    if (width < 380) return AppSpacing.md;
    return 20.0;
  }

  static int gridColumns(BuildContext context, {int maxColumns = 2}) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 760) return maxColumns;
    return 1;
  }
}

/// Constrains page content to a readable width on larger screens.
class ResponsiveContentBox extends StatelessWidget {
  const ResponsiveContentBox({
    super.key,
    required this.child,
    this.maxWidth = AppSpacing.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
