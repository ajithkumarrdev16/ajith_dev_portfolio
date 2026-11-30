import 'package:flutter/material.dart';

/// Mandatory Ivory Editorial color palette.
abstract final class AppColors {
  static const Color primaryBackground = Color(0xFFF7F5EF);
  static const Color secondaryBackground = Color(0xFFEEECE5);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color primaryText = Color(0xFF242424);
  static const Color secondaryText = Color(0xFF66635D);
  static const Color mutedText = Color(0xFF929087);
  static const Color primaryAccent = Color(0xFFB66A46);
  static const Color secondaryAccent = Color(0xFF8E604B);
  static const Color border = Color(0xFFDCD8CE);
  static const Color darkSectionBackground = Color(0xFF242424);
  static const Color darkSectionText = Color(0xFFF7F5EF);

  // Restrained editorial feedback tones
  static const Color success = Color(0xFF3A7D5C);
  static const Color error = Color(0xFFB34438);
}

/// Editorial palette exposed cleanly via `Theme.of(context).extension`.
@immutable
class EditorialPalette extends ThemeExtension<EditorialPalette> {
  const EditorialPalette({
    required this.background,
    required this.secondaryBackground,
    required this.card,
    required this.primaryText,
    required this.secondaryText,
    required this.mutedText,
    required this.primaryAccent,
    required this.secondaryAccent,
    required this.border,
    required this.darkBackground,
    required this.darkText,
    required this.success,
    required this.error,
  });

  final Color background;
  final Color secondaryBackground;
  final Color card;
  final Color primaryText;
  final Color secondaryText;
  final Color mutedText;
  final Color primaryAccent;
  final Color secondaryAccent;
  final Color border;
  final Color darkBackground;
  final Color darkText;
  final Color success;
  final Color error;

  static const EditorialPalette ivory = EditorialPalette(
    background: AppColors.primaryBackground,
    secondaryBackground: AppColors.secondaryBackground,
    card: AppColors.cardBackground,
    primaryText: AppColors.primaryText,
    secondaryText: AppColors.secondaryText,
    mutedText: AppColors.mutedText,
    primaryAccent: AppColors.primaryAccent,
    secondaryAccent: AppColors.secondaryAccent,
    border: AppColors.border,
    darkBackground: AppColors.darkSectionBackground,
    darkText: AppColors.darkSectionText,
    success: AppColors.success,
    error: AppColors.error,
  );

  @override
  EditorialPalette copyWith({
    Color? background,
    Color? secondaryBackground,
    Color? card,
    Color? primaryText,
    Color? secondaryText,
    Color? mutedText,
    Color? primaryAccent,
    Color? secondaryAccent,
    Color? border,
    Color? darkBackground,
    Color? darkText,
    Color? success,
    Color? error,
  }) {
    return EditorialPalette(
      background: background ?? this.background,
      secondaryBackground: secondaryBackground ?? this.secondaryBackground,
      card: card ?? this.card,
      primaryText: primaryText ?? this.primaryText,
      secondaryText: secondaryText ?? this.secondaryText,
      mutedText: mutedText ?? this.mutedText,
      primaryAccent: primaryAccent ?? this.primaryAccent,
      secondaryAccent: secondaryAccent ?? this.secondaryAccent,
      border: border ?? this.border,
      darkBackground: darkBackground ?? this.darkBackground,
      darkText: darkText ?? this.darkText,
      success: success ?? this.success,
      error: error ?? this.error,
    );
  }

  @override
  EditorialPalette lerp(ThemeExtension<EditorialPalette>? other, double t) {
    if (other is! EditorialPalette) return this;
    return EditorialPalette(
      background: Color.lerp(background, other.background, t)!,
      secondaryBackground:
          Color.lerp(secondaryBackground, other.secondaryBackground, t)!,
      card: Color.lerp(card, other.card, t)!,
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      primaryAccent: Color.lerp(primaryAccent, other.primaryAccent, t)!,
      secondaryAccent: Color.lerp(secondaryAccent, other.secondaryAccent, t)!,
      border: Color.lerp(border, other.border, t)!,
      darkBackground: Color.lerp(darkBackground, other.darkBackground, t)!,
      darkText: Color.lerp(darkText, other.darkText, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}
