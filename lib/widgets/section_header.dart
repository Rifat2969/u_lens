import 'package:flutter/material.dart';
import 'package:ubl/theme/text_styles.dart';

/// Section header with title and optional "See All" / "See Less" action.
/// Used across homepage sections (Tasks, Summary, Team Presence).
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onActionTap;
  final TextStyle? titleStyle;
  final TextStyle? actionStyle;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onActionTap,
    this.titleStyle,
    this.actionStyle,
  });

  /// Creates a section header with "See All" action
  const SectionHeader.seeAll({
    super.key,
    required this.title,
    required this.onActionTap,
    this.titleStyle,
    this.actionStyle,
  }) : actionText = "See All";

  /// Creates a section header with "See Details" action
  const SectionHeader.seeDetails({
    super.key,
    required this.title,
    required this.onActionTap,
    this.titleStyle,
    this.actionStyle,
  }) : actionText = "See Details";

  /// Creates a toggleable section header (See All / See Less)
  factory SectionHeader.toggle({
    Key? key,
    required String title,
    required bool isExpanded,
    required VoidCallback onTap,
    TextStyle? titleStyle,
    TextStyle? actionStyle,
  }) {
    return SectionHeader(
      key: key,
      title: title,
      actionText: isExpanded ? "See Less" : "See All",
      onActionTap: onTap,
      titleStyle: titleStyle,
      actionStyle: actionStyle,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: titleStyle ?? AppTextStyles.bodyTitleText),
        if (actionText != null)
          GestureDetector(
            onTap: onActionTap,
            child: Text(actionText!, style: actionStyle ?? AppTextStyles.seeAllText),
          ),
      ],
    );
  }
}
