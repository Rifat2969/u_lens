import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart' show AppTextStyles;
import 'package:ubl/utils/size_config.dart';
import 'package:ubl/widgets/dot_separator.dart';
import 'package:ubl/widgets/section_header.dart';
import 'package:ubl/widgets/status_badge.dart';

import '../../../models/homepage_models/tasks_model.dart';

class TasksList extends StatelessWidget {
  final bool showAllTasks;
  final VoidCallback onToggleTasks;

  const TasksList({super.key, required this.showAllTasks, required this.onToggleTasks});

  @override
  Widget build(BuildContext context) {
    final spacing = SizeConfig.getSpacing(12);
    final padding = SizeConfig.getSpacing(16);
    final iconSize = SizeConfig.getIconSize(DynamicColors.iconSize);
    final containerSize = SizeConfig.getIconSize(DynamicColors.iconContainerSize);

    return RepaintBoundary(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader.toggle(
            title: "Today's Tasks",
            isExpanded: showAllTasks,
            onTap: onToggleTasks,
          ),
          SizedBox(height: spacing),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: Column(
              children: List.generate(showAllTasks ? alltasks.length : 3, (index) {
                var dailyTasks = alltasks[index];
                return _TaskCard(
                  key: ValueKey('task_$index'),
                  task: dailyTasks,
                  index: index,
                  padding: padding,
                  iconSize: iconSize,
                  containerSize: containerSize,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

/// Extracted task card widget for better performance
class _TaskCard extends StatelessWidget {
  final TasksModel task;
  final int index;
  final double padding;
  final double iconSize;
  final double containerSize;

  const _TaskCard({
    super.key,
    required this.task,
    required this.index,
    required this.padding,
    required this.iconSize,
    required this.containerSize,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200 + (index * 100)),
      curve: Curves.easeInOut,
      padding: EdgeInsets.all(padding),
      margin: EdgeInsets.only(bottom: SizeConfig.getSpacing(8)),
      width: 100.width,
      decoration: BoxDecoration(
        color: DynamicColors.cardBackground,
        borderRadius: BorderRadius.circular(DynamicColors.cardRadius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: containerSize,
            width: containerSize,
            decoration: BoxDecoration(
              color: DynamicColors.iconContainerBg,
              borderRadius: BorderRadius.circular(DynamicColors.iconContainerRadius),
            ),
            child: Center(child: _getImageForIndex(index, iconSize)),
          ),
          SizedBox(width: SizeConfig.getSpacing(8)),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.tasks,
                  style: AppTextStyles.secondarytitleText.copyWith(
                    color: DynamicColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: SizeConfig.getSpacing(4)),
                Row(
                  children: [
                    // Clock icon + time (only if time exists)
                    if (task.time != null) ...[
                      SvgPicture.asset(
                        'assets/svg_icons/clock.svg',
                        width: SizeConfig.getIconSize(16),
                        height: SizeConfig.getIconSize(16),
                        colorFilter: ColorFilter.mode(DynamicColors.textSecondary, BlendMode.srcIn),
                      ),
                      SizedBox(width: SizeConfig.getSpacing(4)),
                      Text(task.time!, style: AppTextStyles.bodysubtitleText),
                      // Dot separator
                      DotSeparator.dark(
                        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getSpacing(6)),
                      ),
                    ],
                    // Location icon + location
                    SvgPicture.asset(
                      'assets/svg_icons/MapPin.svg',
                      width: SizeConfig.getIconSize(16),
                      height: SizeConfig.getIconSize(16),
                    ),
                    SizedBox(width: SizeConfig.getSpacing(4)),
                    Expanded(
                      child: Text(
                        task.location,
                        style: AppTextStyles.bodysubtitleText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          StatusBadge(status: task.result),
        ],
      ),
    );
  }

  Widget _getImageForIndex(int index, double size) {
    String path;
    if (index == 0 || index == 3) {
      path = 'assets/images/material.png';
    } else {
      path = 'assets/images/store.png';
    }
    return Image.asset(
      path,
      height: size,
      cacheWidth: (size * 2).toInt(),
    );
  }
}
