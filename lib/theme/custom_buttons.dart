// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/text_styles.dart';

import 'colors.dart';

class CustomButtonStyles {
  static Widget fullButton({
    required VoidCallback onPressed,
    required String text,
    Color? backgroundColor,
    IconData? icon,
    Color color = DynamicColors.primaryColor,
    Color disabledColor = Colors.grey,
    TextAlign textAlignment = TextAlign.center,
    bool enabled = true,
  }) {
    return InkWell(
      onTap: enabled ? onPressed : null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 100.width,
          height: 5.height,
          decoration: ShapeDecoration(
            color: enabled ? (backgroundColor ?? color) : disabledColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Stack(
            children: [
              Align(
                alignment: textAlignment == TextAlign.left
                    ? Alignment.centerLeft
                    : textAlignment == TextAlign.right
                    ? Alignment.centerRight
                    : Alignment.center,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: textAlignment == TextAlign.left ? 16 : 0,
                    right: icon != null ? 50 : 16,
                  ),
                  child: Text(
                    text,
                    style: AppTextStyles.secondarytitleText.copyWith(
                      color: enabled ? Colors.white : Colors.white.withOpacity(0.7),
                    ),
                  ),
                ),
              ),
              // Icon always at center right
              if (icon != null)
                Positioned(
                  right: 16,
                  top: 0,
                  bottom: 0,
                  child: Icon(
                    Icons.arrow_forward_ios,
                    color: enabled ? Colors.white : Colors.white.withOpacity(0.7),
                    size: 22,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget blueHalfButton({
    required VoidCallback onPressed,
    required String text,
    Color color = DynamicColors.primaryColor,
    Color textColor = Colors.white,
  }) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: 42.width,
        height: 5.height,
        alignment: Alignment.center,
        decoration: ShapeDecoration(
          color: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: AppTextStyles.secondarytitleText.copyWith(color: Colors.white),
        ),
      ),
    );
  }

  static Widget whiteHalfButton({
    required VoidCallback onPressed,
    required String text,
    Color borderColor = const Color(0xFFEAF2FF),
  }) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: 42.width,
        height: 5.height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: borderColor,
            width: 2, // Increased border width
          ),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFF464892),
            fontSize: 14,
            fontFamily: 'Fustat',
            fontWeight: FontWeight.w400,
            height: 1.71,
            letterSpacing: 0.14,
          ),
        ),
      ),
    );
  }
}
