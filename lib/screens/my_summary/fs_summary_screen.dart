// fs_summary_screen.dart
import 'package:flutter/material.dart';
import 'package:ubl/screens/my_summary/teams_summary.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';

import '../../extention/number_exe.dart';
import 'my_summary.dart';

class FsSummaryScreen extends StatefulWidget {
  const FsSummaryScreen({super.key});

  @override
  State<FsSummaryScreen> createState() => _FsSummaryScreenState();
}

class _FsSummaryScreenState extends State<FsSummaryScreen> {
  int _selectedIndex = 0;

  String get _appBarTitle {
    return _selectedIndex == 0 ? "My Summary" : "Team Summary";
  }

  Widget _buildToggle(int index, String label) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        width: 43.width,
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
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: _appBarTitle),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            Container(
              width: 95.width,
              height: 5.height,
              clipBehavior: Clip.antiAlias,
              padding: const EdgeInsets.all(7),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              ),
              child: Row(children: [_buildToggle(0, "My Summary"), _buildToggle(1, "Team Summary")]),
            ),
            Expanded(child: _selectedIndex == 0 ? const MySummaryScreen() : const TeamSummaryScreen()),
          ],
        ),
      ),
    );
  }
}
