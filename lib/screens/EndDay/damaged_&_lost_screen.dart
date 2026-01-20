import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../models/end_my_day_models/POSM_damage_lost_model.dart' show posmDamageLostData, POSMDamageLostModel;
import '../../../theme/colors.dart' show DynamicColors;
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../theme/custom_radio.dart';
import 'damaged_items_screen.dart';

class DamagedLostScreen extends StatefulWidget {
  const DamagedLostScreen({super.key});

  @override
  State<DamagedLostScreen> createState() => _DamagedLostScreenState();
}

class _DamagedLostScreenState extends State<DamagedLostScreen> {
  final List<POSMDamageLostModel> _damageLostData = posmDamageLostData;
  String? _selectedReason;
  final List<String> _reasons = ["Yes", "No"];

  void _updateDamageQuantity(int areaIndex, int itemIndex, int newQuantity) {
    setState(() {
      _damageLostData[areaIndex].items[itemIndex].damageQuantity = newQuantity;
    });
  }

  void _updateLostQuantity(int areaIndex, int itemIndex, int newQuantity) {
    setState(() {
      _damageLostData[areaIndex].items[itemIndex].lostQuantity = newQuantity;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Damage/Lost Report"),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 70.width,
              child: Text("Were any of the items damaged or lost?", style: AppTextStyles.title),
            ),
            SizedBox(height: 2.height),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: _reasons.map((reason) {
                      final isSelected = _selectedReason == reason;
                      return CustomRadio(
                        selected: isSelected,
                        label: reason,
                        labelStyle: AppTextStyles.secondaryText,
                        onTap: () {
                          setState(() => _selectedReason = reason);
                        },
                      );
                    }).toList(),
                  ),

                  if (_selectedReason == "Yes") ...[
                    SizedBox(height: 2.height),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _damageLostData.length,
                        itemBuilder: (context, areaIndex) {
                          final area = _damageLostData[areaIndex];
                          return Container(
                            margin: EdgeInsets.only(bottom: 3.height),
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          area.areaName,
                                          style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 28.width,
                                        child: Text(
                                          "Damage",
                                          style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 25.width,
                                        child: Text(
                                          "Lost",
                                          style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 1.height),

                                Column(
                                  children: List.generate(area.items.length, (itemIndex) {
                                    final item = area.items[itemIndex];
                                    return Container(
                                      padding: EdgeInsets.symmetric(vertical: 1.2.height, horizontal: 16),
                                      decoration: BoxDecoration(
                                        border: itemIndex < area.items.length - 1
                                            ? Border(bottom: BorderSide(color: Colors.grey.shade200))
                                            : null,
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item.posmName,
                                              style: AppTextStyles.secondaryText.copyWith(fontSize: 15),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 25.width,
                                            child: Container(
                                              height: 4.height,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        if (item.damageQuantity > 0) {
                                                          _updateDamageQuantity(
                                                            areaIndex,
                                                            itemIndex,
                                                            item.damageQuantity - 1,
                                                          );
                                                        }
                                                      },
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.remove,
                                                          size: 23,
                                                          color: item.damageQuantity > 0
                                                              ? DynamicColors.primaryColor
                                                              : Colors.grey,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      color: Colors.white,
                                                      child: Center(
                                                        child: Text(
                                                          item.damageQuantity.toString(),
                                                          style: AppTextStyles.secondaryText.copyWith(fontSize: 15),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        _updateDamageQuantity(
                                                          areaIndex,
                                                          itemIndex,
                                                          item.damageQuantity + 1,
                                                        );
                                                      },
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.add,
                                                          size: 23,
                                                          color: DynamicColors.primaryColor,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 5),
                                          SizedBox(
                                            width: 25.width,
                                            child: Container(
                                              height: 4.height,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        if (item.lostQuantity > 0) {
                                                          _updateLostQuantity(
                                                            areaIndex,
                                                            itemIndex,
                                                            item.lostQuantity - 1,
                                                          );
                                                        }
                                                      },
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.remove,
                                                          size: 23,
                                                          color: item.lostQuantity > 0
                                                              ? DynamicColors.primaryColor
                                                              : Colors.grey,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      color: Colors.white,
                                                      child: Center(
                                                        child: Text(
                                                          item.lostQuantity.toString(),
                                                          style: AppTextStyles.secondaryText.copyWith(fontSize: 15),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        _updateLostQuantity(
                                                          areaIndex,
                                                          itemIndex,
                                                          item.lostQuantity + 1,
                                                        );
                                                      },
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.add,
                                                          size: 23,
                                                          color: DynamicColors.primaryColor,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                  if (_selectedReason != "Yes") const Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(
          text: "Next",
          backgroundColor: _selectedReason != null ? null : const Color(0xFFC9C9C9),

          onPressed: _selectedReason != null
              ? () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => DamagedItemsPhotoScreen()));
                }
              : () {},
        ),
      ),
    );
  }
}
