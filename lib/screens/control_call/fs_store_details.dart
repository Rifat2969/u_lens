// ignore_for_file: deprecated_member_use, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/control_call_models/store_status_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/control_call_models/FSStoreDetailsModel.dart';
import '../../theme/custom_buttons.dart';
import '../joint_call/fs_group_photo.dart';
import 'feedback_screen.dart';

class FsStoreDetails extends StatefulWidget {
  const FsStoreDetails({super.key, required this.storeStatus, required this.selectedTabIndex});
  final StoreStatusModel storeStatus;
  final int selectedTabIndex; // Add this

  @override
  State<FsStoreDetails> createState() => _FsStoreDetailsState();
}

class _FsStoreDetailsState extends State<FsStoreDetails> {
  List<String> categories = [
    'Category Shelf Display',
    'Share Of Shelf',
    'Share Of Sachet',
    'Share Of Visibility Material',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Store Details'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 9.height,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.storeStatus.storeName,
                          style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.primaryColor),
                        ),
                        SizedBox(height: 4),
                        Text(widget.storeStatus.address, style: AppTextStyles.bodysubtitleText),
                        SizedBox(height: 4),
                        Text('Outlet code: ${widget.storeStatus.code}', style: AppTextStyles.bodysubtitleText),
                      ],
                    ),
                  ),
                  SizedBox(width: 12),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: ShapeDecoration(
                      color: widget.storeStatus.status == 'passed' ? Color(0xFFACF7B6) : Color(0xFFF7ACAC),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      widget.storeStatus.status[0].toUpperCase() + widget.storeStatus.status.substring(1),
                      style: TextStyle(
                        color: widget.storeStatus.status == 'passed' ? Color(0xFF004700) : Color(0xFFDF1037),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 2.height),

            SizedBox(
              height: 10.height,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Container(
                    width: 25.width,
                    margin: EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: Center(
                      child: SvgPicture.asset('assets/svg_icons/Image.svg', color: DynamicColors.primaryColor),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 2.height),
            Text('Submitted by:', style: AppTextStyles.secondarytitleText),
            SizedBox(height: 1.height),
            Text(
              fsStoreDetails[0].cmName,
              style: TextStyle(
                color: const Color(0xFF48484A),
                fontSize: 14,
                fontFamily: 'Fustat',
                fontWeight: FontWeight.w400,
                height: 1.71,
                letterSpacing: 0.14,
              ),
            ),
            Row(
              children: [
                Text(
                  '${fsStoreDetails[0].time}, ',
                  style: TextStyle(
                    color: const Color(0xFF48484A),
                    fontSize: 14,
                    fontFamily: 'Fustat',
                    fontWeight: FontWeight.w400,
                    height: 1.71,
                    letterSpacing: 0.14,
                  ),
                ),
                Text(
                  fsStoreDetails[0].date,
                  style: TextStyle(
                    color: const Color(0xFF48484A),
                    fontSize: 14,
                    fontFamily: 'Fustat',
                    fontWeight: FontWeight.w400,
                    height: 1.71,
                    letterSpacing: 0.14,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.height),
            Expanded(
              child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: index < categories.length - 1 ? 1.height : 0),
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    width: 100.width,
                    height: 5.height,
                    alignment: Alignment.centerLeft,
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(width: 1, color: const Color(0xFFBFBFBF)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          categories[index],
                          style: TextStyle(
                            color: const Color(0xFF1C1C1E),
                            fontSize: 12,
                            fontFamily: 'Archivo',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Spacer(),
                        SvgPicture.asset('assets/svg_icons/down_arrow.svg'),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(
          text: 'Next',
          onPressed: () {
            if (widget.selectedTabIndex == 1) {
              // Joint Call
              Navigator.push(context, MaterialPageRoute(builder: (context) => FsGroupPhoto()));
            } else {
              // Control Call
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FeedbackScreen(status: widget.storeStatus.status)),
              );
            }
          },
        ),
      ),
    );
  }
}
