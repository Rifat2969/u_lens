import 'package:flutter/widgets.dart';

class SizeConfig {
  static double width = 0;
  static double height = 0;
  static double statusBar = 0;
  static double bottomBar = 0;

  static bool isPortrait = false;
  static bool isSmall = false;
  static bool isMobile = false;
  static bool isTablet = false;
  static bool isDesktop = false;
  static bool bottomNotch = false;

  // Responsive breakpoints
  static const double smallPhoneWidth = 320;
  static const double mediumPhoneWidth = 375;
  static const double largePhoneWidth = 414;
  static const double tabletWidth = 600;

  // Base design width (Figma design width)
  static const double designWidth = 360;
  static const double designHeight = 800;

  static void initMediaQuery(BuildContext context) {
    var mediaQuery = MediaQuery.of(context);
    width = mediaQuery.size.width;
    height = mediaQuery.size.height;
    statusBar = mediaQuery.padding.top;
    bottomBar = mediaQuery.viewPadding.bottom;
    bottomNotch = mediaQuery.viewPadding.bottom > 0;
    
    isSmall = width <= smallPhoneWidth;
    isMobile = width < tabletWidth;
    isTablet = width >= tabletWidth && width < 1024;
    isDesktop = width >= 1100;
  }

  static void initLayoutBuilder(BoxConstraints constraints, Orientation orientation) {
    width = constraints.maxWidth;
    height = constraints.maxHeight;
    isSmall = width <= smallPhoneWidth;
    isMobile = width < tabletWidth;
    isTablet = width >= tabletWidth && width < 1024;
    isDesktop = width >= 1100;
    isPortrait = orientation == Orientation.portrait;
  }

  /// Get responsive width based on design width (360px)
  static double getWidth(double designValue) {
    return (designValue / designWidth) * width;
  }

  /// Get responsive height based on design height (800px)
  static double getHeight(double designValue) {
    return (designValue / designHeight) * height;
  }

  /// Get responsive font size
  static double getFontSize(double designFontSize) {
    final scaleFactor = width / designWidth;
    // Clamp scale factor to prevent fonts from being too small or too large
    final clampedScale = scaleFactor.clamp(0.8, 1.3);
    return designFontSize * clampedScale;
  }

  /// Get responsive padding/margin
  static double getSpacing(double designSpacing) {
    final scaleFactor = width / designWidth;
    final clampedScale = scaleFactor.clamp(0.85, 1.2);
    return designSpacing * clampedScale;
  }

  /// Get responsive icon size
  static double getIconSize(double designIconSize) {
    final scaleFactor = width / designWidth;
    final clampedScale = scaleFactor.clamp(0.9, 1.15);
    return designIconSize * clampedScale;
  }

  /// Check if device is a small phone
  static bool get isSmallPhone => width <= smallPhoneWidth;

  /// Check if device is a medium phone
  static bool get isMediumPhone => width > smallPhoneWidth && width <= mediumPhoneWidth;

  /// Check if device is a large phone
  static bool get isLargePhone => width > mediumPhoneWidth && width < tabletWidth;

  /// Get horizontal padding based on screen size
  static double get horizontalPadding {
    if (isSmallPhone) return 12;
    if (isMediumPhone) return 14;
    if (isLargePhone) return 16;
    return 20; // tablet+
  }

  /// Get card width for 2-column grid
  static double get gridCardWidth => (width - (horizontalPadding * 2) - 8) / 2;

  /// Get quick action card width
  static double get quickActionCardWidth {
    if (isSmallPhone) return 90;
    if (isMediumPhone) return 98;
    return 104;
  }

  /// Get quick action card height
  static double get quickActionCardHeight {
    if (isSmallPhone) return 80;
    if (isMediumPhone) return 84;
    return 88;
  }
}
