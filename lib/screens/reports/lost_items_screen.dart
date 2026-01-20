// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/report_page_model/lost_items_model.dart';

import '../../../theme/colors.dart';
import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../../theme/text_styles.dart' show AppTextStyles;

class LostItemsScreen extends StatefulWidget {
  const LostItemsScreen({super.key});

  @override
  State<LostItemsScreen> createState() => _LostItemsScreenState();
}

class _LostItemsScreenState extends State<LostItemsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.backgroundColor,
      appBar: CustomAppBar(title: 'Lost Items'),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: allLostItems.length,
              itemBuilder: (context, index) {
                var LostItems = allLostItems[index];
                return Container(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 15, vertical: 10),
                  margin: EdgeInsetsGeometry.symmetric(vertical: 10),
                  width: 100.width,
                  height: 12.height,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            LostItems.ProductName,
                            style: AppTextStyles.bodyTitleText,
                          ),
                          Text(LostItems.DamagedDate, style: AppTextStyles.secondaryText),
                        ],
                      ),
                      Spacer(),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          width: 80,
                          height: 80,
                          color: Colors.white,
                          child: Image.asset('assets/images/Banner.jpg', fit: BoxFit.cover),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
