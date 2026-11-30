import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

/// Ivory Editorial typography combining Playfair Display headings and Inter body/labels.
abstract final class AppTypography {
  static const List<String> _serifFallback = [
    'Georgia',
    'Times New Roman',
    'serif',
  ];

  static const List<String> _sansFallback = [
    'SF Pro Text',
    'Roboto',
    'sans-serif',
  ];

  static TextTheme buildTextTheme() {
    final sansBase = GoogleFonts.interTextTheme();

    TextStyle serif({
      required double size,
      required FontWeight weight,
      double height = 1.15,
      double letterSpacing = -0.4,
      Color color = AppColors.primaryText,
    }) {
      return GoogleFonts.playfairDisplay(
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        color: color,
      ).copyWith(fontFamilyFallback: _serifFallback);
    }

    TextStyle sans(
      TextStyle? base, {
      required double size,
      required FontWeight weight,
      double height = 1.55,
      double letterSpacing = 0.0,
      Color color = AppColors.secondaryText,
    }) {
      return (base ?? const TextStyle()).copyWith(
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        color: color,
        fontFamilyFallback: _sansFallback,
      );
    }

    return sansBase.copyWith(
      displayLarge: serif(
        size: 42,
        weight: FontWeight.w600,
        height: 1.08,
        letterSpacing: -0.8,
      ),
      displayMedium: serif(
        size: 34,
        weight: FontWeight.w600,
        height: 1.12,
        letterSpacing: -0.6,
      ),
      displaySmall: serif(
        size: 30,
        weight: FontWeight.w600,
        height: 1.16,
        letterSpacing: -0.5,
      ),
      headlineLarge: serif(
        size: 28,
        weight: FontWeight.w600,
        height: 1.2,
        letterSpacing: -0.4,
      ),
      headlineMedium: serif(
        size: 24,
        weight: FontWeight.w600,
        height: 1.24,
        letterSpacing: -0.3,
      ),
      headlineSmall: serif(
        size: 21,
        weight: FontWeight.w500,
        height: 1.28,
        letterSpacing: -0.2,
      ),
      titleLarge: serif(
        size: 19,
        weight: FontWeight.w600,
        height: 1.3,
        letterSpacing: -0.1,
      ),
      titleMedium: sans(
        sansBase.titleMedium,
        size: 16,
        weight: FontWeight.w600,
        height: 1.4,
        color: AppColors.primaryText,
      ),
      titleSmall: sans(
        sansBase.titleSmall,
        size: 14,
        weight: FontWeight.w600,
        height: 1.4,
        color: AppColors.primaryText,
      ),
      bodyLarge: sans(
        sansBase.bodyLarge,
        size: 15.5,
        weight: FontWeight.w400,
        height: 1.65,
        color: AppColors.secondaryText,
      ),
      bodyMedium: sans(
        sansBase.bodyMedium,
        size: 14,
        weight: FontWeight.w400,
        height: 1.6,
        color: AppColors.secondaryText,
      ),
      bodySmall: sans(
        sansBase.bodySmall,
        size: 12.5,
        weight: FontWeight.w400,
        height: 1.5,
        color: AppColors.secondaryText,
      ),
      labelLarge: sans(
        sansBase.labelLarge,
        size: 13.5,
        weight: FontWeight.w500,
        height: 1.3,
        letterSpacing: 0.3,
        color: AppColors.primaryText,
      ),
      labelMedium: sans(
        sansBase.labelMedium,
        size: 12,
        weight: FontWeight.w500,
        height: 1.3,
        letterSpacing: 0.6,
        color: AppColors.secondaryText,
      ),
      labelSmall: sans(
        sansBase.labelSmall,
        size: 11,
        weight: FontWeight.w500,
        height: 1.25,
        letterSpacing: 1.1,
        color: AppColors.mutedText,
      ),
    );
  }

  /// Inter Medium label style for eyebrows, project indexes, and compact tags.
  static TextStyle label({
    Color color = AppColors.secondaryText,
    double size = 11.5,
    FontWeight weight = FontWeight.w500,
    double letterSpacing = 1.2,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
      fontFeatures: const [FontFeature.tabularFigures()],
    ).copyWith(fontFamilyFallback: _sansFallback);
  }
}
