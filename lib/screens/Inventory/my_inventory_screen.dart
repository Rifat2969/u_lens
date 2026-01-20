// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/inventory_models/inventory_area_model.dart';
import 'package:ubl/models/inventory_models/inventory_count_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/inventory_models/inventory_item_model.dart';
import '../../theme/custom_padding.dart';

class MyInventoryScreen extends StatefulWidget {
  const MyInventoryScreen({super.key});

  @override
  State<MyInventoryScreen> createState() => _MyInventoryScreenState();
}

class _MyInventoryScreenState extends State<MyInventoryScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'My Inventory'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Top summary counts
            SizedBox(
              height: 10.height,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: allCMInventoryCounts.length,
                itemBuilder: (context, index) {
                  var InventoryCounts = allCMInventoryCounts[index];
                  return Container(
                    width: 28.width,
                    margin: EdgeInsets.only(
                      left: index == 0 ? 0 : 7,
                      right: index == allCMInventoryCounts.length - 1 ? 0 : 7,
                    ),
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          InventoryCounts.type,
                          style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                        ),
                        SizedBox(height: 7),
                        Text(
                          InventoryCounts.quantity.toString(),
                          style: AppTextStyles.bodyTitleText.copyWith(color: Colors.black),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 1.7.height),

            // Category tabs
            SizedBox(
              height: 4.height,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: allInventoryArea.length,
                itemBuilder: (context, index) {
                  var InventoryArea = allInventoryArea[index];
                  bool isSelected = index == selectedIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                      alignment: Alignment.center,
                      width: index == 0 ? 12.width : null,
                      margin: EdgeInsets.only(
                        left: index == 0 ? 0 : 5,
                        right: index == allInventoryArea.length - 1 ? 0 : 5,
                      ),
                      decoration: ShapeDecoration(
                        color: isSelected ? DynamicColors.primaryColor : Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                      ),
                      child: Text(
                        InventoryArea.area,
                        style: AppTextStyles.secondarytitleText.copyWith(
                          color: isSelected ? Colors.white : DynamicColors.primaryColor,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 2.height),

            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: allInventoryItems.length,
                itemBuilder: (context, categoryIndex) {
                  final category = allInventoryItems[categoryIndex];

                  return Container(
                    margin: EdgeInsets.only(bottom: 3.height),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(category.name, style: AppTextStyles.bodyTitleText),

                        ListView.builder(
                          padding: EdgeInsets.zero,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: category.items.length,
                          itemBuilder: (context, itemIndex) {
                            final item = category.items[itemIndex];

                            return Column(
                              children: [
                                SizedBox(height: 1.height),
                                Row(
                                  children: [
                                    Image.asset('assets/images/camera.png'),
                                    SizedBox(width: 10),
                                    Text(
                                      item.name,
                                      style: TextStyle(
                                        color: const Color(0xFF0F0E0E),
                                        fontSize: 14,
                                        fontFamily: 'Fustat',
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.14,
                                      ),
                                    ),
                                    Spacer(),
                                    Text(
                                      item.quantity.toString(),
                                      style: TextStyle(
                                        color: const Color(0xFF0F0E0E),
                                        fontSize: 14,
                                        fontFamily: 'Fustat',
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.14,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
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
