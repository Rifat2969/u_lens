import 'package:flutter/material.dart';
import 'package:ubl/theme/colors.dart';

class AppTextStyles {
  // Figma: 12px Fustat Regular - for subtitles, metadata
  static const TextStyle bodysubtitleText = TextStyle(
    color: DynamicColors.textSecondary,
    fontSize: 12,
    fontFamily: 'Fustat',
    fontWeight: FontWeight.w400,
  );

  // Figma: 14px Fustat Regular - for body content
  static const TextStyle secondaryText = TextStyle(
    color: DynamicColors.textPrimary,
    fontSize: 14,
    fontFamily: 'Fustat',
    fontWeight: FontWeight.w400,
  );

  // Figma: 14px Fustat SemiBold - for emphasized body text
  static const TextStyle bodyText = TextStyle(
    color: DynamicColors.textPrimary,
    fontSize: 14,
    fontFamily: 'Fustat',
    fontWeight: FontWeight.w600,
  );

  // Figma: 14px Fustat SemiBold - for card titles, action items
  static const TextStyle secondarytitleText = TextStyle(
    color: DynamicColors.textSecondary,
    fontSize: 14,
    fontFamily: 'Fustat',
    fontWeight: FontWeight.w600,
  );

  // Figma: 16px Archivo SemiBold - for section titles
  static const TextStyle bodyTitleText = TextStyle(
    color: DynamicColors.textPrimary,
    fontSize: 16,
    fontFamily: 'Archivo',
    fontWeight: FontWeight.w600,
  );

  // Figma: 16px Archivo Regular - for general titles
  static const TextStyle title = TextStyle(
    color: DynamicColors.textPrimary,
    fontSize: 16,
    fontFamily: 'Archivo',
    fontWeight: FontWeight.w400,
  );

  // Figma: 20px Archivo Regular - for appbar greeting
  static const TextStyle appbarText = TextStyle(
    color: Colors.white,
    fontSize: 20,
    fontFamily: 'Archivo',
    fontWeight: FontWeight.w400,
  );

  // Figma: 14px Archivo SemiBold - for "See All" links
  static const TextStyle seeAllText = TextStyle(
    color: DynamicColors.seeAllColor,
    fontSize: 14,
    fontFamily: 'Archivo',
    fontWeight: FontWeight.w600,
  );

  // Figma: 20px Fustat Regular - for large numbers
  static const TextStyle largeNumber = TextStyle(
    color: Colors.black,
    fontSize: 20,
    fontFamily: 'Fustat',
    fontWeight: FontWeight.w400,
  );

  // Figma: 12px Fustat SemiBold - for badge text
  static const TextStyle badgeText = TextStyle(fontSize: 12, fontFamily: 'Fustat', fontWeight: FontWeight.w600);

  // Figma: 12px Fustat SemiBold - for secondary numbers (e.g., /12 in "8/12")
  static const TextStyle secondaryNumber = TextStyle(
    color: DynamicColors.textTertiary,
    fontSize: 12,
    fontFamily: 'Fustat',
    fontWeight: FontWeight.w600,
  );
}
