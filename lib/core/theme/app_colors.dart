import 'package:flutter/material.dart';

/// Design System: Ethereal Intellect
/// Dari Stitch project: Astra AI Study Companion
abstract class AppColors {
  // === SURFACE ===
  static const Color surface = Color(0xFF0F131F);
  static const Color surfaceDim = Color(0xFF0F131F);
  static const Color surfaceBright = Color(0xFF353946);
  static const Color surfaceContainerLowest = Color(0xFF0A0E1A);
  static const Color surfaceContainerLow = Color(0xFF171B28);
  static const Color surfaceContainer = Color(0xFF1B1F2C);
  static const Color surfaceContainerHigh = Color(0xFF262A37);
  static const Color surfaceContainerHighest = Color(0xFF313442);

  // === ON SURFACE ===
  static const Color onSurface = Color(0xFFDFE2F3);
  static const Color onSurfaceVariant = Color(0xFFCDC3D0);

  // === OUTLINE ===
  static const Color outline = Color(0xFF968E9A);
  static const Color outlineVariant = Color(0xFF4A454F);

  // === PRIMARY (Soft Lavender) ===
  static const Color primary = Color(0xFFECD7FF);
  static const Color onPrimary = Color(0xFF3F2160);
  static const Color primaryContainer = Color(0xFFD8B4FE);
  static const Color onPrimaryContainer = Color(0xFF604283);
  static const Color primaryFixed = Color(0xFFEFDBFF);
  static const Color primaryFixedDim = Color(0xFFDBB8FF);

  // === SECONDARY (Ethereal Blue) ===
  static const Color secondary = Color(0xFFA1CDE3);
  static const Color onSecondary = Color(0xFF003546);
  static const Color secondaryContainer = Color(0xFF1E4C5F);
  static const Color onSecondaryContainer = Color(0xFF90BBD1);

  // === TERTIARY ===
  static const Color tertiary = Color(0xFFDDDFE1);
  static const Color onTertiary = Color(0xFF2D3133);
  static const Color tertiaryContainer = Color(0xFFC1C3C5);
  static const Color onTertiaryContainer = Color(0xFF4D5052);

  // === ERROR ===
  static const Color error = Color(0xFFFFB4AB);
  static const Color onError = Color(0xFF690005);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onErrorContainer = Color(0xFFFFDAD6);

  // === BACKGROUND ===
  static const Color background = Color(0xFF0F131F);
  static const Color onBackground = Color(0xFFDFE2F3);

  // === INVERSE ===
  static const Color inverseSurface = Color(0xFFDFE2F3);
  static const Color inverseOnSurface = Color(0xFF2C303D);
  static const Color inversePrimary = Color(0xFF6F5092);

  // === TINT ===
  static const Color surfaceTint = Color(0xFFDBB8FF);

  // === GRADIENT HELPERS ===
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFECD7FF), Color(0xFFA1CDE3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF0A0E1A), Color(0xFF0F131F), Color(0xFF171B28)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static RadialGradient primaryGlow({double radius = 0.7}) => RadialGradient(
        colors: [
          primaryContainer.withOpacity(0.25),
          Colors.transparent,
        ],
        radius: radius,
      );
}
