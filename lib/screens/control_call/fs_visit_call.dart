import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/control_call/fs_outlet_status.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/control_call_models/cm_updates_model.dart';
import '../../theme/custom_buttons.dart';
import '../../theme/custom_calender.dart';

class FsVisitCall extends StatefulWidget {
  const FsVisitCall({super.key});

  @override
  State<FsVisitCall> createState() => _FsVisitCallState();
}

class _FsVisitCallState extends State<FsVisitCall> {
  String? _selectedStatus;
  final List<String> _status = ["Passed", "Failed"];
  DateTime? _selectedDate;
  int _selectedIndex = 0;
  Widget _buildToggle(int index, String label) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        width: 43.8.width,
        height: 3.5.height,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        decoration: ShapeDecoration(
          color: (isSelected ? DynamicColors.primaryColor : Colors.white),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: (isSelected ? Colors.white : DynamicColors.primaryColor),
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.backgroundColor,
      appBar: CustomAppBar(title: 'Visit Call'),
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 100.width,
                height: 5.height,
                clipBehavior: Clip.antiAlias,
                padding: EdgeInsetsGeometry.all(7),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                ),
                child: Row(children: [_buildToggle(0, 'Control Call'), _buildToggle(1, 'Joint Call')]),
              ),
              SizedBox(height: 2.height),
              Text('Select Date', style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.primaryColor)),
              SizedBox(height: 1.height),
              Container(
                height: 5.height,
                width: 100.width,
                padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 1, color: const Color(0xFFBFBFBF)),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      _selectedDate != null
                          ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                          : 'Date',
                      style: TextStyle(
                        color: const Color(0xFF48484A),
                        fontSize: 14,
                        fontFamily: 'Fustat',
                        fontWeight: FontWeight.w600,
                        height: 1.71,
                        letterSpacing: 0.14,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          backgroundColor: Colors.white,
                          context: context,
                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          builder: (context) {
                            return SizedBox(
                              height: 60.height,
                              child: Padding(
                                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                                child: CustomCalendar(
                                  selectedDate: _selectedDate,
                                  onDateSelected: (date) {
                                    setState(() {
                                      _selectedDate = date;
                                    });
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Icon(Icons.calendar_month_outlined, color: DynamicColors.primaryColor, size: 24),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 2.height),
              Text('Select CM', style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.primaryColor)),
              SizedBox(height: 1.height),
              SizedBox(
                height: 36.height,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: allCMVisitCallUpdates.length,
                  itemBuilder: (context, index) {
                    var cmVisitCallUpdate = allCMVisitCallUpdates[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: 15),
                      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                      width: 100.width,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cmVisitCallUpdate.name,
                                  style: TextStyle(
                                    color: const Color(0xFF1C1C1E),
                                    fontSize: 14,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Task : ',
                                        style: TextStyle(
                                          color: const Color(0xFF48484A),
                                          fontSize: 12,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      TextSpan(
                                        text: '${cmVisitCallUpdate.task}%',
                                        style: TextStyle(
                                          color: const Color(0xFF48484A),
                                          fontSize: 12,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'Quality ${cmVisitCallUpdate.quality.toString()}%',
                            style: AppTextStyles.bodysubtitleText,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 2.height),

              Text(
                'Status',
                style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.primaryColor, fontSize: 18),
              ),
              SizedBox(height: 1.height),
              Column(
                children: [
                  ..._status.map((reason) {
                    final isSelected = _selectedStatus == reason;
                    return Padding(
                      padding: EdgeInsets.only(bottom: 1.5.height),
                      child: Row(
                        children: [
                          _buildCustomRadio(
                            selected: isSelected,
                            onTap: () {
                              setState(() {
                                _selectedStatus = reason;
                              });
                            },
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedStatus = reason;
                              });
                            },
                            child: Text(reason, style: AppTextStyles.secondaryText),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(
          text: 'Next',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    FsOutletStatus(selectedStatus: _selectedStatus?.toLowerCase(), selectedTabIndex: _selectedIndex),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCustomRadio({required bool selected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: DynamicColors.primaryColor, width: selected ? 7 : 2),
        ),
        child: Center(
          child: selected
              ? Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}
