// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/report_page_model/damaged_items_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

class DamagedItemsScreen extends StatefulWidget {
  const DamagedItemsScreen({super.key});

  @override
  State<DamagedItemsScreen> createState() => _DamagedItemsScreenState();
}

class _DamagedItemsScreenState extends State<DamagedItemsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.backgroundColor,
      appBar: CustomAppBar(title: 'Damaged Items'),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: allDamagedItems.length,
              itemBuilder: (context, index) {
                var DamagedItems = allDamagedItems[index];
                return Container(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 15, vertical: 10),
                  margin: EdgeInsetsGeometry.symmetric(vertical: 10),
                  width: 100.width,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            DamagedItems.ProductName,
                            style: AppTextStyles.bodyTitleText,
                          ),
                          Text(DamagedItems.DamagedDate, style: AppTextStyles.secondaryText),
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
