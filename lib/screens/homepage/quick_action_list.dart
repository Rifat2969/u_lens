import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/homepage_models/quick_action_model.dart';
import 'package:ubl/screens/Materials/materials_screen.dart';
import 'package:ubl/screens/control_call/fs_visit_call.dart';
import 'package:ubl/screens/profile/training_materials_screen.dart';
import 'package:ubl/screens/route/territory_selection_screen.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';
import 'package:ubl/utils/size_config.dart';

import '../../../auth/auth_service.dart';
import '../AI_result/AI_result_screen.dart';
import '../Inventory/my_inventory_screen.dart';
import '../payment_monitoring/payment_monitoring_screen.dart';
import '../profile/leave_screen.dart';
import '../visit_call/visit_call_screen.dart';

class QuickActionsList extends StatelessWidget {
  const QuickActionsList({super.key});

  List<QuickActions> get _userActions {
    if (AuthService.isFS) {
      return fsActions;
    } else {
      return cmActions;
    }
  }

  @override
  Widget build(BuildContext context) {
    final userActions = _userActions;
    final isFS = AuthService.isFS;

    // Responsive sizing
    final cardWidth = SizeConfig.quickActionCardWidth;
    final cardHeight = SizeConfig.quickActionCardHeight;
    final iconSize = SizeConfig.getIconSize(DynamicColors.iconSize);
    final spacing = SizeConfig.getSpacing(8);

    return RepaintBoundary(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isFS)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: spacing,
                mainAxisSpacing: spacing,
                childAspectRatio: 1.1,
              ),
              itemCount: userActions.length,
              itemBuilder: (context, index) {
                var action = userActions[index];
                return _QuickActionCard(
                  key: ValueKey('fs_action_$index'),
                  action: action,
                  iconSize: iconSize,
                  onTap: () => _handleActionTap(context, index),
                  child: _getImageForIndex(index, iconSize),
                );
              },
            )
          else
            SizedBox(
              height: cardHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                itemCount: userActions.length,
                separatorBuilder: (_, i) => SizedBox(width: spacing),
                itemBuilder: (context, index) {
                  var action = userActions[index];
                  return _CMQuickActionCard(
                    key: ValueKey('cm_action_$index'),
                    action: action,
                    width: cardWidth,
                    height: cardHeight,
                    iconSize: iconSize,
                    imagePath: _getCMImagePath(index),
                    onTap: () => _handleActionTap(context, index),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  void _handleActionTap(BuildContext context, int index) {
    if (AuthService.isFS) {
      _handleFSActions(context, index);
    } else {
      _handleCMActions(context, index);
    }
  }

  void _handleCMActions(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const VisitCallScreen()));
        break;
      case 1:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const MyInventoryScreen()));
        break;
      case 2:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const AIResultScreen()));
        break;
      case 3:
        showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          builder: (_) {
            return FractionallySizedBox(
              heightFactor: 0.6,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: DynamicColors.cardBackground,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      width: 10.width,
                      height: 4,
                      decoration: BoxDecoration(color: const Color(0xFFDEDEDE), borderRadius: BorderRadius.circular(4)),
                    ),
                    SizedBox(height: 15.height),
                    SizedBox(height: 3.height),
                    Text(
                      'From Pending to Upload : 0',
                      style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.textSecondary, fontSize: 20),
                    ),
                    SizedBox(height: 3.height),
                    Text(
                      'Image Pending to Upload : 1',
                      style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.textSecondary, fontSize: 20),
                    ),
                    SizedBox(height: 6.height),
                    Container(width: 50.width, height: 1, color: Colors.black26),
                    SizedBox(height: 1.height),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Retry',
                          style: AppTextStyles.secondaryText.copyWith(
                            color: const Color(0xA530D158),
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(width: 20.width),
                        Text(
                          'Done',
                          style: AppTextStyles.secondaryText.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: DynamicColors.linkColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
        break;
    }
  }

  void _handleFSActions(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const FsVisitCall()));
        break;

      case 1:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const MaterialsScreen()));
        break;
      case 2:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const TerritorySelectionScreen()));
        break;
      case 3:
        Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentMonitoringScreen()));
        break;
      case 5:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const LeaveScreen()));
        break;

      case 8:
        Navigator.push(context, MaterialPageRoute(builder: (context) => TrainingMaterialsScreen()));
        break;
      /*
      case 10:
        Navigator.push(context, MaterialPageRoute(builder: (context) => CmDetailsScreen()));
        break;*/
    }
  }

  String _getFSImagePath(int index) {
    switch (index) {
      case 0:
        return 'assets/images/pinned_map.png';
      case 1:
        return 'assets/images/inventory.png';
      case 2:
        return 'assets/images/route.png';
      case 3:
        return 'assets/images/manuals.png';
      case 5:
        return 'assets/images/leave.png';
      case 4:
        return 'assets/images/challenge.png';
      case 6:
        return 'assets/images/Upload.png';
      /*  case 7:
        return 'assets/images/team.png';
      case 8:
        return 'assets/images/Upload.png';
      case 9:
        return 'assets/images/tracking.png';
      case 10:
        return 'assets/images/pinned_map.png';*/
      default:
        return '';
    }
  }

  Widget _getImageForIndex(int index, double iconSize) {
    final path = _getFSImagePath(index);
    if (path.isEmpty) return const SizedBox.shrink();
    return Image.asset(path, fit: BoxFit.contain, cacheWidth: (iconSize * 2).toInt());
  }

  String _getCMImagePath(int index) {
    switch (index) {
      case 0:
        return 'assets/images/pinned_map.png';
      case 1:
        return 'assets/images/inventory.png';
      case 2:
        return 'assets/images/aiResult.png';
      case 3:
        return 'assets/images/Upload.png';
      default:
        return 'assets/images/pinned_map.png';
    }
  }
}

/// Extracted widget for FS quick action cards
class _QuickActionCard extends StatelessWidget {
  final QuickActions action;
  final double iconSize;
  final VoidCallback onTap;
  final Widget child;

  const _QuickActionCard({
    super.key,
    required this.action,
    required this.iconSize,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getSpacing(8), vertical: SizeConfig.getSpacing(8)),
        decoration: BoxDecoration(
          color: DynamicColors.cardBackground,
          borderRadius: BorderRadius.circular(DynamicColors.cardRadius),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: iconSize, height: iconSize, child: child),
            SizedBox(height: SizeConfig.getSpacing(4)),
            Flexible(
              child: Text(
                action.action,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF48484A),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Extracted widget for CM quick action cards
class _CMQuickActionCard extends StatelessWidget {
  final QuickActions action;
  final double width;
  final double height;
  final double iconSize;
  final String imagePath;
  final VoidCallback onTap;

  const _CMQuickActionCard({
    super.key,
    required this.action,
    required this.width,
    required this.height,
    required this.iconSize,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getSpacing(8), vertical: SizeConfig.getSpacing(8)),
        decoration: BoxDecoration(
          color: DynamicColors.cardBackground,
          borderRadius: BorderRadius.circular(DynamicColors.cardRadius),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: iconSize,
              height: iconSize,
              child: Image.asset(imagePath, fit: BoxFit.contain, cacheWidth: (iconSize * 2).toInt()),
            ),
            SizedBox(height: SizeConfig.getSpacing(4)),
            Flexible(
              child: Text(
                action.action,
                textAlign: TextAlign.center,
                style: AppTextStyles.secondarytitleText.copyWith(fontSize: SizeConfig.getFontSize(12)),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
