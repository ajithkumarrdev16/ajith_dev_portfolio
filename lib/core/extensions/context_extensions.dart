import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Convenient context accessors for palette tokens, typography, and motion preferences.
extension BuildContextEditorialExtensions on BuildContext {
  EditorialPalette get palette =>
      Theme.of(this).extension<EditorialPalette>() ?? EditorialPalette.ivory;

  TextTheme get textTheme => Theme.of(this).textTheme;

  bool get prefersReducedMotion => MediaQuery.disableAnimationsOf(this);
}
