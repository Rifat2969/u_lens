import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/cm_details_model.dart';
import 'package:ubl/screens/location_validation/type_selection.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

class CmDetailsScreen extends StatefulWidget {
  const CmDetailsScreen({super.key});

  @override
  State<CmDetailsScreen> createState() => _CmDetailsScreenState();
}

class _CmDetailsScreenState extends State<CmDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Location Validation'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            Row(
              children: [
                Text('CM Details', style: AppTextStyles.bodyTitleText),
                Spacer(),
                Text('Pending Qty', style: AppTextStyles.bodyTitleText),
              ],
            ),
            SizedBox(height: 2.height),
            Expanded(
              child: ListView.builder(
                itemCount: cmDetailsList.length,
                itemBuilder: (context, index) {
                  var cmDetails = cmDetailsList[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => TypeSelection()));
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      width: 100.width,
                      padding: EdgeInsetsGeometry.only(left: 10, right: 25, top: 10, bottom: 10),
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('FS Name: ${cmDetails.fsName}', style: AppTextStyles.secondaryText),
                              Text('Usercode: ${cmDetails.userCode}', style: AppTextStyles.bodysubtitleText),
                            ],
                          ),
                          Spacer(),
                          Text(
                            cmDetails.qty.toString(),
                            style: AppTextStyles.bodyTitleText.copyWith(color: Color(0xFFDF1037)),
                          ),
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
