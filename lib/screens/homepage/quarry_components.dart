import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/homepage_models/updates_model.dart' show allCMUpdates, allFSUpdates, Updates;
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';
import 'package:ubl/utils/size_config.dart';

import '../../../auth/auth_service.dart';

class QuarryComponents extends StatelessWidget {
  const QuarryComponents({super.key});

  @override
  Widget build(BuildContext context) {
    final isFS = AuthService.isFS;
    final userUpdates = isFS ? allFSUpdates : allCMUpdates;
    final spacing = SizeConfig.getSpacing(8);
    final padding = SizeConfig.getSpacing(12);
    final iconSize = SizeConfig.getIconSize(DynamicColors.iconSize);
    final containerSize = SizeConfig.getIconSize(DynamicColors.iconContainerSize);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isFS ? Text('Information Summary', style: AppTextStyles.bodyTitleText) : SizedBox(height: 0),
        SizedBox(height: 1.5.height),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            childAspectRatio: 1.9,
          ),
          itemCount: userUpdates.length,
          itemBuilder: (context, index) {
            final update = userUpdates[index];
            return _QuarryCard(
              key: ValueKey('quarry_$index'),
              update: update,
              index: index,
              isFS: isFS,
              padding: padding,
              iconSize: iconSize,
              containerSize: containerSize,
            );
          },
        ),
      ],
    );
  }
}

class _QuarryCard extends StatelessWidget {
  final Updates update;
  final int index;
  final bool isFS;
  final double padding;
  final double iconSize;
  final double containerSize;

  const _QuarryCard({
    super.key,
    required this.update,
    required this.index,
    required this.isFS,
    required this.padding,
    required this.iconSize,
    required this.containerSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: DynamicColors.cardBackground,
        borderRadius: BorderRadius.circular(DynamicColors.cardRadius),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(update.quarry, style: AppTextStyles.bodysubtitleText),
                SizedBox(height: SizeConfig.getSpacing(4)),
                isFS
                    ? Text('${update.completedValue}${update.targetValue}', style: AppTextStyles.largeNumber)
                    : _buildCMValue(),
              ],
            ),
          ),
          SizedBox(
            width: containerSize,
            height: containerSize,
            child: Center(
              child: SizedBox(width: iconSize, height: iconSize, child: _getImage()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCMValue() {
    if (index == 0) {
      return Text.rich(
        TextSpan(
          children: [
            TextSpan(text: update.completedValue, style: AppTextStyles.largeNumber),
            TextSpan(text: '/${update.targetValue}', style: AppTextStyles.largeNumber.copyWith(fontSize: 14)),
          ],
        ),
      );
    } else if (index == 2) {
      return Text('${update.completedValue}%', style: AppTextStyles.largeNumber);
    } else {
      return Text(update.targetValue, style: AppTextStyles.largeNumber);
    }
  }

  Widget _getImage() {
    final imagePath = isFS ? _getFSImagePath() : _getCMImagePath();
    return Image.asset(
      imagePath,
      fit: BoxFit.contain,
      cacheWidth: (iconSize * 2).toInt(), // Cache at 2x for retina
    );
  }

  String _getCMImagePath() {
    switch (index) {
      case 0:
        return 'assets/images/pjp.png';
      case 1:
        return 'assets/images/map.png';
      case 2:
        return 'assets/images/fire.png';
      case 3:
        return 'assets/images/box.png';
      default:
        return 'assets/images/box.png';
    }
  }

  String _getFSImagePath() {
    switch (index) {
      case 0:
        return 'assets/images/map.png';
      case 1:
        return 'assets/images/pendingOutlets.png';
      case 2:
        return 'assets/images/store.png';
      case 3:
        return 'assets/images/failedOutlets.png';
      case 4:
        return 'assets/images/store.png';
      default:
        return 'assets/images/failedOutlets.png';
    }
  }
}
