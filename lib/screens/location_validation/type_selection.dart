import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/custom_calender.dart';

class TypeSelection extends StatefulWidget {
  const TypeSelection({super.key});

  @override
  State<TypeSelection> createState() => _TypeSelectionState();
}

class _TypeSelectionState extends State<TypeSelection> with TickerProviderStateMixin {
  late AnimationController _dropdownController;
  late Animation<double> _dropdownAnimation;

  bool _showTypeDropdown = false;
  String _selectedType = "Please Select";

  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _dropdownController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _dropdownAnimation = CurvedAnimation(parent: _dropdownController, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _dropdownController.dispose();
    super.dispose();
  }

  Widget _buildSelectContainer({required String text, required VoidCallback onTap}) {
    return Container(
      width: 40.width,
      padding: EdgeInsetsGeometry.all(10),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1, color: const Color(0xFFBFBFBF)),
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      child: Row(children: [Text(text), Spacer(), Icon(Icons.keyboard_arrow_down_rounded)]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Location Validation'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select Date', style: AppTextStyles.bodyTitleText),
            SizedBox(height: 1.height),
            Container(
              padding: EdgeInsetsGeometry.all(10),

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
                    _selectedDate == null
                        ? 'Date'
                        : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                    style: AppTextStyles.secondaryText,
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () async {
                      await showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.white,
                        builder: (context) {
                          return SizedBox(
                            height: 60.height,
                            child: CustomCalendar(
                              selectedDate: DateTime.now(),
                              onDateSelected: (date) {
                                setState(() {
                                  _selectedDate = date;
                                });
                                Navigator.pop(context);
                              },
                            ),
                          );
                        },
                      );
                    },
                    child: Image.asset('assets/images/calender.png', height: 30),
                  ),
                ],
              ),
            ),
            SizedBox(height: 2.height),
            Row(
              children: [
                Text('Validation Type', style: AppTextStyles.bodyTitleText),
                SizedBox(width: 20.width),
                Text('Route', style: AppTextStyles.bodyTitleText),
              ],
            ),
            SizedBox(height: 2.height),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _showTypeDropdown = !_showTypeDropdown;
                      if (_showTypeDropdown) {
                        _dropdownController.forward();
                      } else {
                        _dropdownController.reverse();
                      }
                    });
                  },
                  child: _buildSelectContainer(text: _selectedType, onTap: () {}),
                ),
                SizedBox(width: 8.width),
                _buildSelectContainer(text: "Please Select", onTap: () {}),
              ],
            ),
            SizeTransition(
              sizeFactor: _dropdownAnimation,
              axisAlignment: -1,
              child: Container(
                width: 40.width,
                margin: const EdgeInsets.only(top: 5),
                padding: const EdgeInsets.all(10),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 1, color: const Color(0xFFBFBFBF)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedType = "Physical";
                          _showTypeDropdown = false;
                          _dropdownController.reverse();
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(children: [Text("Physical")]),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedType = "Virtual";
                          _showTypeDropdown = false;
                          _dropdownController.reverse();
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(children: [Text("Virtual")]),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
