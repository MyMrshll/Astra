/// App-wide constant values
abstract class AppConstants {
  static const String appName = 'Astra AI';
  static const String appTagline = 'Your Intelligent Study Companion';

  // Spacing (8px base unit dari design system)
  static const double spaceUnit = 8.0;
  static const double space1 = 8.0;
  static const double space2 = 16.0;
  static const double space3 = 24.0;
  static const double space4 = 32.0;
  static const double space6 = 48.0;
  static const double space8 = 64.0;

  // Padding container
  static const double containerPaddingMobile = 24.0;
  static const double containerPaddingDesktop = 48.0;
  static const double gutter = 16.0;
  static const double elementGap = 12.0;

  // Border radius
  static const double radiusSm = 8.0;
  static const double radiusMd = 16.0;  // DEFAULT
  static const double radiusLg = 24.0;
  static const double radiusXl = 32.0;
  static const double radiusXxl = 48.0;
  static const double radiusFull = 9999.0;

  // Animation durations
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationMedium = Duration(milliseconds: 300);
  static const Duration durationSlow = Duration(milliseconds: 600);
  static const Duration durationGlow = Duration(milliseconds: 2000);

  // Subjects
  static const List<String> subjects = [
    'Matematika',
    'Fisika',
    'Kimia',
    'Biologi',
    'Sejarah',
    'Bahasa Inggris',
    'Pemrograman',
    'Ekonomi',
  ];
}
