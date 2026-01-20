import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as google_maps;
import 'package:ubl/extention/number_exe.dart';

import '../../../theme/custom_appBar.dart' show CustomAppBarWithDate;
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../../theme/text_styles.dart' show AppTextStyles;
import '../../models/attendence/location_data_model.dart';
import '../../theme/colors.dart';
import '../../theme/custom_padding.dart';

class ConfirmAttendence extends StatefulWidget {
  const ConfirmAttendence({super.key});

  @override
  State<ConfirmAttendence> createState() => _ConfirmAttendenceState();
}

class _ConfirmAttendenceState extends State<ConfirmAttendence> with SingleTickerProviderStateMixin {
  LocationData? _selectedLocation;
  bool _isDropdownOpen = false;

  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    setState(() {
      _isDropdownOpen = !_isDropdownOpen;
      if (_isDropdownOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    final day = now.day;
    final suffix = _getDaySuffix(day);
    return "${_getWeekday(now.weekday)} $day$suffix ${_getMonth(now.month)} ${now.year}";
  }

  String _getDaySuffix(int day) {
    if (day >= 11 && day <= 13) return 'th';
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  String _getWeekday(int weekday) {
    const names = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return names[weekday - 1];
  }

  String _getMonth(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  void _confirmLocation() {
    // Return true to indicate attendance was confirmed
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = _getFormattedDate();
    return Scaffold(
      appBar: CustomAppBarWithDate(title: "Attendance Verification", date: formattedDate, showBackButton: true),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("SELECT TOWN", style: AppTextStyles.title),
                    SizedBox(height: 0.6.height),
                    GestureDetector(
                      onTap: _toggleDropdown,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1, color: DynamicColors.linkColor),
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(_selectedLocation?.name ?? 'Select Location', style: AppTextStyles.title),
                            Icon(
                              _isDropdownOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                              color: DynamicColors.dropdownIconColor,
                              size: 28,
                            ),
                          ],
                        ),
                      ),
                    ),
                    ClipRect(
                      child: SizeTransition(
                        sizeFactor: _animation,
                        axisAlignment: -1.0,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: allLocationsData.length,
                          itemBuilder: (context, index) {
                            var loc = allLocationsData[index];
                            return ListTile(
                              title: Text(loc.name, style: AppTextStyles.title),
                              onTap: () {
                                setState(() {
                                  _selectedLocation = loc;
                                  _toggleDropdown();
                                });
                              },
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      height: 60.height,
                      width: double.infinity,
                      child: google_maps.GoogleMap(
                        initialCameraPosition: google_maps.CameraPosition(
                          target: google_maps.LatLng(23.814244486700037, 90.42406318780733),
                          zoom: 14.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Row(
              children: [
                CustomButtonStyles.whiteHalfButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  text: 'Retry',
                ),
                Spacer(),
                CustomButtonStyles.blueHalfButton(onPressed: _confirmLocation, text: "Confirm Location"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
