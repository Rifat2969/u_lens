import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:ubl/extention/number_exe.dart';

import '../../theme/colors.dart';
import '../../theme/text_styles.dart';

class OutletStatus extends StatefulWidget {
  const OutletStatus({super.key});

  @override
  State<OutletStatus> createState() => _OutletStatusState();
}

class _OutletStatusState extends State<OutletStatus> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Outlet Status', style: AppTextStyles.bodyTitleText),
          SizedBox(height: 2.height),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 40.width,
                height: 40.width,
                child: CircularPercentIndicator(
                  radius: 16.width,
                  lineWidth: 15.0,
                  percent: 0.72,
                  progressColor: DynamicColors.primaryColor,
                  backgroundColor: const Color(0xFFE4E8F2),
                  circularStrokeCap: CircularStrokeCap.round,
                ),
              ),
              SizedBox(width: 10.width),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Passed : 40 (80%)', style: AppTextStyles.secondaryText),
                  Text('Failed : 40 (80%)', style: AppTextStyles.secondaryText),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
