import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/materials_page_models/materials_distribution_model.dart';
import 'package:ubl/screens/custom_bottom_nav_Bar.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/custom_buttons.dart';

class ConfirmDistributionScreen extends StatefulWidget {
  final MaterialsDistributionModel distributionData;
  final List<Map<String, int>> updatedCounts;
  final String territoryName;
  final String territoryType;
  const ConfirmDistributionScreen({
    super.key,
    required this.distributionData,
    required this.updatedCounts,
    required this.territoryName,
    required this.territoryType,
  });

  @override
  State<ConfirmDistributionScreen> createState() => _ConfirmDistributionScreenState();
}

class _ConfirmDistributionScreenState extends State<ConfirmDistributionScreen> {
  @override
  Widget build(BuildContext context) {
    int totalMaterialsCount = widget.updatedCounts.fold(0, (prev, element) {
      return prev + element.values.fold(0, (sum, count) => sum + count);
    });

    return Scaffold(
      appBar: CustomAppBar(title: 'Confirm Distribution'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      Text('Territory', style: AppTextStyles.title),
                      Spacer(),
                      Text(widget.territoryName, style: AppTextStyles.title),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(widget.territoryType, style: AppTextStyles.title),
                      Spacer(),
                      Text(widget.distributionData.distributionPoints.length.toString(), style: AppTextStyles.title),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('Distributed Materials', style: AppTextStyles.title),
                      Spacer(),
                      Text(totalMaterialsCount.toString(), style: AppTextStyles.title),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 2.height),

              ...widget.distributionData.distributionPoints.asMap().entries.map(
                (entry) => Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.value.userName,
                        style: AppTextStyles.title.copyWith(color: DynamicColors.primaryColor),
                      ),
                      const SizedBox(height: 16),
                      Column(
                        children: [
                          _buildMaterialRow("Shelf Talker", widget.updatedCounts[entry.key]["Shelf Talker"] ?? 0),
                          _buildMaterialRow("Display Stand", widget.updatedCounts[entry.key]["Display Stand"] ?? 0),
                          _buildMaterialRow("Banners", widget.updatedCounts[entry.key]["Banners"] ?? 0),
                          _buildMaterialRow("Posters", widget.updatedCounts[entry.key]["Posters"] ?? 0),
                          _buildMaterialRow("Cutout", widget.updatedCounts[entry.key]["Cutout"] ?? 0),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(
          text: 'Continue',
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => CustomBottomNavBar()),
              (Route<dynamic> route) => false,
            );
          },
        ),
      ),
    );
  }

  Widget _buildMaterialRow(String materialName, int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(materialName, style: AppTextStyles.secondaryText)),
        Expanded(
          flex: 1,
          child: Text(count.toString().padLeft(2, '0'), style: AppTextStyles.secondaryText, textAlign: TextAlign.right),
        ),
      ],
    );
  }
}
