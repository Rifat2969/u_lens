import 'package:flutter/material.dart';
import 'package:ubl/models/homepage_models/team_presence_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';
import 'package:ubl/utils/size_config.dart';
import 'package:ubl/widgets/section_header.dart';

import '../../auth/auth_service.dart';
import '../../models/homepage_models/updates_model.dart';
import '../profile/attendence_screen.dart';

class TeamPresenceList extends StatelessWidget {
  const TeamPresenceList({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = SizeConfig.getSpacing(16);
    final spacing = SizeConfig.getSpacing(12);
    final itemSpacing = SizeConfig.getSpacing(8);
    final isFS = AuthService.isFS;
    final userUpdates = isFS ? allFSUpdates : allCMUpdates;
    return RepaintBoundary(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader.seeDetails(
            title: 'Attendence Summary',
            onActionTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => AttendenceScreen()));
            },
          ),
          SizedBox(height: spacing),
          Container(
            padding: EdgeInsets.all(padding),
            width: double.infinity,
            decoration: BoxDecoration(
              color: DynamicColors.cardBackground,
              borderRadius: BorderRadius.circular(DynamicColors.cardRadius),
            ),
            child: Column(
              children: [
                for (int i = 0; i < allTeams.length; i++)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: itemSpacing),
                    child: Row(
                      key: ValueKey('team_$i'),
                      children: [
                        Text(allTeams[i].title, style: AppTextStyles.secondaryText),
                        const Spacer(),
                        Text(allTeams[i].value.toString(), style: AppTextStyles.secondaryText),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
