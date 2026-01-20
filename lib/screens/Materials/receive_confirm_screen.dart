// In receive_confirm_screen.dart
import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/materials_page_models/allocation_info_model.dart'
    show AllocationInfoModel, sampleAllocationList;
import 'package:ubl/models/materials_page_models/receive_materials_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/custom_padding.dart';
import '../custom_bottom_nav_Bar.dart';

class ReceiveConfirmScreen extends StatefulWidget {
  final List<ReceiveMaterialsModel> allocatedProducts;

  const ReceiveConfirmScreen({super.key, required this.allocatedProducts});

  @override
  State<ReceiveConfirmScreen> createState() => _ReceiveConfirmScreenState();
}

class _ReceiveConfirmScreenState extends State<ReceiveConfirmScreen> {
  final AllocationInfoModel allocationInfo = sampleAllocationList[0];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Confirm'),
      backgroundColor: DynamicColors.backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: DynamicPadding.bodyPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 100.width,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Allocated by: ${allocationInfo.allocatedBy}', style: AppTextStyles.secondaryText),
                    SizedBox(height: 0.3.height),
                    Text('Allocation Date: ${allocationInfo.formattedDate}', style: AppTextStyles.secondaryText),
                    SizedBox(height: 0.3.height),
                    Text('Item categories: ${allocationInfo.itemCategories}', style: AppTextStyles.secondaryText),
                    SizedBox(height: 0.3.height),
                    Text('Total Items: ${allocationInfo.totalItems}', style: AppTextStyles.secondaryText),
                  ],
                ),
              ),
              SizedBox(height: 2.height),

              Text('Allocated Products', style: AppTextStyles.bodyTitleText),
              SizedBox(height: 2.height),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 10),
        child: CustomButtonStyles.fullButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => CustomBottomNavBar()));
          },
          text: "Confirm",
        ),
      ),
    );
  }
}
