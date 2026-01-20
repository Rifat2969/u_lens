// ignore_for_file: depend_on_referenced_packages

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/custom_bottom_nav_Bar.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../theme/colors.dart';
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../../theme/custom_calender.dart';
import '../../theme/custom_padding.dart';

class LeaveApplyScreen extends StatefulWidget {
  const LeaveApplyScreen({super.key});

  @override
  State<LeaveApplyScreen> createState() => _LeaveApplyScreenState();
}

class _LeaveApplyScreenState extends State<LeaveApplyScreen> {
  String? _selectedReason;
  final List<String> _reasons = ["Sick leave", "Casual Leave", "Annual Leave"];
  DateTime? _startDate;
  DateTime? _endDate;
  File? _selectedImage;

  void _showCalendarBottomSheet(bool isStartDate) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
          ),
          child: SafeArea(
            child: CustomCalendar(
              title: isStartDate ? 'SELECT START DATE' : 'SELECT END DATE',
              selectedDate: isStartDate ? _startDate : _endDate,
              onDateSelected: (selectedDate) {
                setState(() {
                  if (isStartDate) {
                    _startDate = selectedDate;
                  } else {
                    _endDate = selectedDate;
                  }
                });
                Navigator.pop(context);
              },
            ),
          ),
        );
      },
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return DateFormat('dd MMM yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Apply for new leave'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => _showCalendarBottomSheet(true),
                    child: Container(
                      width: 44.2.width,
                      padding: const EdgeInsets.all(10),
                      clipBehavior: Clip.antiAlias,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Text(
                                _startDate == null ? 'Start date' : _formatDate(_startDate),
                                style: _startDate == null ? AppTextStyles.secondaryText : AppTextStyles.secondaryText,
                              ),
                              SizedBox(width: 10),
                              if (_startDate == null)
                                const Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: Color(0xFF9575CD)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 2.width),
                  GestureDetector(
                    onTap: () => _showCalendarBottomSheet(false),
                    child: Container(
                      width: 44.2.width,
                      padding: const EdgeInsets.all(10),
                      clipBehavior: Clip.antiAlias,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _endDate == null ? 'End date' : _formatDate(_endDate),
                                style: _endDate == null ? AppTextStyles.secondaryText : AppTextStyles.secondaryText,
                              ),
                              SizedBox(width: 10),
                              if (_endDate == null)
                                const Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: Color(0xFF9575CD)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.height),
              Text('Leave Type', style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.primaryColor)),
              SizedBox(height: 2.height),
              ..._reasons.map((reason) {
                final isSelected = _selectedReason == reason;
                return Padding(
                  padding: EdgeInsets.only(bottom: 1.5.height),
                  child: Row(
                    children: [
                      _buildCustomRadio(
                        selected: isSelected,
                        onTap: () {
                          setState(() {
                            _selectedReason = reason;
                          });
                        },
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedReason = reason;
                          });
                        },
                        child: Text(reason, style: AppTextStyles.secondaryText.copyWith(color: Color(0xFF48484A))),
                      ),
                    ],
                  ),
                );
              }),
              SizedBox(height: 2.height),
              Text('Remark', style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.primaryColor)),
              SizedBox(height: 1.height),
              SizedBox(
                height: 12.height,
                child: TextField(
                  cursorColor: Colors.black,
                  style: const TextStyle(color: Colors.black),
                  textAlignVertical: TextAlignVertical.top,
                  decoration: InputDecoration(
                    hintText: 'Additional details',
                    hintStyle: AppTextStyles.secondaryText,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(width: 1, color: Color(0xFF1A1A1A)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 1, color: DynamicColors.primaryColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  maxLines: null,
                  expands: true,
                ),
              ),
              SizedBox(height: 2.height),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(
          text: "Send",
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const CustomBottomNavBar()),
              (route) => false,
            );
          },
        ),
      ),
    );
  }

  Widget _buildCustomRadio({required bool selected, VoidCallback? onTap}) {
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
