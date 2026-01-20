import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../models/end_my_day_models/POSM_return_model.dart' show POSMReturnModel, posmReturnData;
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../theme/custom_radio.dart';
import 'damaged_&_lost_screen.dart' show DamagedLostScreen;
import 'end_process_screen.dart' show EndProcessScreen;

class EndDayScreen extends StatefulWidget {
  const EndDayScreen({super.key});

  @override
  State<EndDayScreen> createState() => _EndDayScreenState();
}

class _EndDayScreenState extends State<EndDayScreen> {
  final List<POSMReturnModel> _posmData = posmReturnData;

  void _updateReturnQuantity(int areaIndex, int itemIndex, int newQuantity) {
    setState(() {
      _posmData[areaIndex].items[itemIndex].returnQuantity = newQuantity;
    });
  }

  String? _selectedReason;
  final List<String> _reasons = ["Yes", "No"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'End my day'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 70.width,
              child: Text(
                _selectedReason == "Yes"
                    ? "Do you want to return any POSM item?"
                    : "Do you want to return or report damage/lost POSM?",
                style: AppTextStyles.title,
              ),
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
                        itemCount: _posmData.length,
                        itemBuilder: (context, areaIndex) {
                          final area = _posmData[areaIndex];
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
                                      Expanded(
                                        child: Text(
                                          "In hand",
                                          style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 28.width,
                                        child: Text(
                                          "Return",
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
                                          Expanded(
                                            child: Text(
                                              item.inHand.toString(),
                                              style: AppTextStyles.secondaryText.copyWith(fontSize: 15),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 28.width,
                                            child: Container(
                                              height: 4.height,
                                              decoration: BoxDecoration(
                                                border: Border.all(color: Colors.white),
                                                borderRadius: BorderRadius.circular(12),
                                                color: Colors.white,
                                              ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        if (item.returnQuantity > 0) {
                                                          _updateReturnQuantity(
                                                            areaIndex,
                                                            itemIndex,
                                                            item.returnQuantity - 1,
                                                          );
                                                        }
                                                      },
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.remove,
                                                          size: 23,
                                                          color: item.returnQuantity > 0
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
                                                          item.returnQuantity.toString(),
                                                          style: AppTextStyles.secondaryText.copyWith(fontSize: 15),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        if (item.returnQuantity < item.inHand) {
                                                          _updateReturnQuantity(
                                                            areaIndex,
                                                            itemIndex,
                                                            item.returnQuantity + 1,
                                                          );
                                                        }
                                                      },
                                                      child: Center(
                                                        child: Icon(
                                                          Icons.add,
                                                          size: 23,
                                                          color: item.returnQuantity < item.inHand
                                                              ? DynamicColors.primaryColor
                                                              : Colors.grey,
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
          text: "Continue",
          backgroundColor: _selectedReason != null ? null : const Color(0xFFC9C9C9),
          onPressed: _selectedReason != null
              ? () {
                  if (_selectedReason == "No") {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const EndProcessScreen()));
                  } else {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const DamagedLostScreen()));
                  }
                }
              : () {},
        ),
      ),
    );
  }
}
