import 'package:flutter/material.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';
import 'package:ubl/utils/size_config.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  final double? height;
  final double? horizontalPadding;
  final double textOpacity;

  const StatusBadge({super.key, required this.status, this.height, this.horizontalPadding, this.textOpacity = 0.7});

  bool get _isCompleted => status.toLowerCase() == "completed";

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? SizeConfig.getHeight(32),
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding ?? SizeConfig.getSpacing(12)),
      decoration: BoxDecoration(
        color: _isCompleted ? DynamicColors.completedBadgeBg : DynamicColors.pendingBadgeBg,
        borderRadius: BorderRadius.circular(DynamicColors.badgeRadius),
      ),
      alignment: Alignment.center,
      child: Opacity(
        opacity: textOpacity,
        child: Text(
          status,
          style: AppTextStyles.badgeText.copyWith(
            color: _isCompleted ? DynamicColors.completedBadgeText : DynamicColors.pendingBadgeText,
          ),
        ),
      ),
    );
  }
}
