/// App-wide spacing constants.
/// Use these for consistent padding, margins, and gaps throughout the app.
class AppSpacing {
  AppSpacing._();

  // Base spacing values (in logical pixels)
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;

  // Specific use cases
  static const double cardPadding = 16.0;
  static const double sectionGap = 20.0;
  static const double itemGap = 8.0;
  static const double iconTextGap = 4.0;
  
  // Screen edge padding
  static const double screenHorizontal = 16.0;
  static const double screenVertical = 16.0;
}

/// Animation duration constants
class AppDurations {
  AppDurations._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
}
