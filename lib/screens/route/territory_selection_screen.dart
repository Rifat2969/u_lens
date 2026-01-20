import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/route/market_selection_screen.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/materials_page_models/territory_location_model.dart';

class TerritorySelectionScreen extends StatefulWidget {
  const TerritorySelectionScreen({super.key});

  @override
  State<TerritorySelectionScreen> createState() => _TerritorySelectionScreenState();
}

class _TerritorySelectionScreenState extends State<TerritorySelectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Route'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Town Name', style: AppTextStyles.bodyTitleText),
            SizedBox(height: 1.height),
            Container(
              padding: EdgeInsetsGeometry.all(10),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  side: BorderSide(width: 1, color: const Color(0xFFBFBFBF)),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Row(
                children: [
                  Text('Please Select', style: AppTextStyles.secondaryText),
                  Spacer(),
                  Icon(Icons.keyboard_arrow_down_rounded, color: DynamicColors.primaryColor, size: 28),
                ],
              ),
            ),
            SizedBox(height: 2.height),
            Text('Select Territory', style: AppTextStyles.appbarText.copyWith(color: DynamicColors.primaryColor)),
            SizedBox(height: 2.height),
            Flexible(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: FSTerritoryLocations.length,
                itemBuilder: (context, index) {
                  var territoryLocation = FSTerritoryLocations[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MarketSelectionScreen(
                            title: territoryLocation.location,
                            counts: territoryLocation.outletCount,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsetsGeometry.symmetric(vertical: 8),
                      padding: EdgeInsets.all(10),
                      width: 100.width,
                      height: 7.height,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Row(
                        children: [
                          Text(territoryLocation.location, style: AppTextStyles.title),
                          Spacer(),
                          Text('${territoryLocation.outletCount} outlets', style: AppTextStyles.title),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_ios, color: DynamicColors.primaryColor, size: 22),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
