// ignore_for_file: deprecated_member_use, file_names

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? titleWidget;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Color backgroundColor;
  final Color textColor;
  final Widget? actionIcon;
  final VoidCallback? onActionPressed;
  final TabBar? tabBar;

  const CustomAppBar({
    super.key,
    this.title = '',
    this.titleWidget,
    this.showBackButton = true,
    this.onBackPressed,
    this.backgroundColor = DynamicColors.primaryColor,
    this.textColor = Colors.white,
    this.actionIcon,
    this.onActionPressed,
    this.tabBar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          height: 16.height,
          color: backgroundColor,
          child: Stack(
            children: [
              if (tabBar != null && title.isEmpty && !showBackButton)
                Positioned(
                  bottom: 30,
                  left: 0,
                  right: 0,
                  child: SizedBox(width: MediaQuery.of(context).size.width * 0.9, child: tabBar!),
                )
              else
                Align(
                  alignment: const Alignment(0, 0.4),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    child: Row(
                      children: [
                        if (showBackButton) ...[
                          GestureDetector(
                            onTap: onBackPressed ?? () => Navigator.of(context).pop(),
                            child: Row(
                              children: [
                                Text('    '),
                                SvgPicture.asset('assets/svg_icons/backArrow.svg', height: 15.5, color: textColor),
                                Text('  '),
                              ],
                            ),
                          ),
                        ],
                        Expanded(
                          child: titleWidget ?? Text(title, style: AppTextStyles.appbarText.copyWith(color: textColor)),
                        ),
                        if (actionIcon != null) ...[
                          SizedBox(width: 1.width),
                          GestureDetector(onTap: onActionPressed, child: actionIcon!),
                        ],
                      ],
                    ),
                  ),
                ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 16,
                  decoration: ShapeDecoration(
                    color: DynamicColors.backgroundColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(16.height);
}

class CustomAppBarWithDate extends CustomAppBar {
  final String? date;
  @override
  final String title;

  const CustomAppBarWithDate({
    super.key,
    required this.title,
    this.date,
    super.showBackButton = true,
    super.onBackPressed,
    super.backgroundColor = DynamicColors.primaryColor,
    super.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 16.height,
      color: backgroundColor,
      child: Stack(
        children: [
          Positioned(
            left: 16,
            top: 7.height,
            child: Row(
              children: [
                if (showBackButton) ...[
                  GestureDetector(
                    onTap: onBackPressed ?? () => Navigator.of(context).pop(),
                    child: Row(
                      children: [
                        Text(' '),
                        SvgPicture.asset('assets/svg_icons/backArrow.svg', height: 15.5, color: textColor),
                        Text('     '),
                      ],
                    ),
                  ),
                ],
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.appbarText.copyWith(color: textColor)),
                    SizedBox(height: 2),
                    Text(date ?? "", style: AppTextStyles.bodysubtitleText.copyWith(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ),
          // White curved section at the bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 16,
              decoration: ShapeDecoration(
                color: DynamicColors.backgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(20.height);
}
