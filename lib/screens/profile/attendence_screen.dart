// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../auth/auth_service.dart';
import '../../models/attendence/my_attendence_model.dart';
import '../../models/attendence/team_attendence_model.dart';
import '../../models/team/teams_model.dart';
import '../../theme/custom_calender.dart';
import '../../theme/custom_padding.dart';

class AttendenceScreen extends StatefulWidget {
  const AttendenceScreen({super.key});

  @override
  State<AttendenceScreen> createState() => _AttendenceScreenState();
}

class _AttendenceScreenState extends State<AttendenceScreen> {
  DateTime _selectedDate = DateTime.now();
  DateTime _leftSelectedDate = DateTime.now();
  DateTime _rightSelectedDate = DateTime.now();
  int _selectedIndex = AuthService.isFS ? 0 : 1;
  String? _selectedTeamMember;

  Widget _buildToggle(int index, String label) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        width: 43.5.width,
        height: 3.5.height,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        decoration: ShapeDecoration(
          color: (isSelected ? DynamicColors.primaryColor : Colors.white),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(
          label,
          style: TextStyle(color: (isSelected ? Colors.white : DynamicColors.primaryColor), fontSize: 14),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isFS = AuthService.isFS;
    final bool isCM = !isFS;
    final int itemCount = (!isCM && _selectedIndex == 0) ? teamData.length : allMyAttendenceData.length;

    return Scaffold(
      backgroundColor: DynamicColors.backgroundColor,
      appBar: CustomAppBar(
        title: 'Attendance',
        actionIcon: (_selectedIndex == 0)
            ? null
            : Row(
                children: [
                  SizedBox(
                    width: 4.height,
                    height: 4.height,
                    child: Image.asset('assets/images/calender.png', fit: BoxFit.contain),
                  ),
                  SizedBox(width: 15),
                ],
              ),
        onActionPressed: (_selectedIndex == 0)
            ? null
            : () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,
                  builder: (_) {
                    return FractionallySizedBox(
                      heightFactor: 0.6,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                        ),
                        child: CustomCalendar(
                          selectedDate: _selectedDate,
                          onDateSelected: (date) {
                            setState(() {
                              _selectedDate = date;
                            });
                            Navigator.pop(context);
                          },
                          title: 'Select Date',
                        ),
                      ),
                    );
                  },
                );
              },
      ),
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isCM)
              Container(
                width: 95.width,
                height: 5.height,
                clipBehavior: Clip.antiAlias,
                padding: const EdgeInsets.all(7),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                ),
                child: Row(children: [_buildToggle(0, "Team's Attendance"), _buildToggle(1, "My Attendance")]),
              )
            else
              const SizedBox(height: 10),
            if (_selectedIndex == 0)
              Column(
                children: [
                  SizedBox(height: 2.height),
                  Row(
                    children: [
                      // Left container - Date (uses _leftSelectedDate)
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.transparent,
                            isScrollControlled: true,
                            builder: (_) {
                              return FractionallySizedBox(
                                heightFactor: 0.6,
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                  ),
                                  child: CustomCalendar(
                                    selectedDate: _leftSelectedDate,
                                    onDateSelected: (date) {
                                      setState(() {
                                        _leftSelectedDate = date;
                                      });
                                      Navigator.pop(context);
                                    },
                                    title: 'Select Date',
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          width: 44.width,
                          height: 6.height,
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(width: 1, color: Color(0xFF1F36C7)),
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Row(
                            children: [
                              Text(
                                DateFormat('d MMM yyyy').format(_leftSelectedDate),
                                style: const TextStyle(
                                  color: Color(0xFF48484A),
                                  fontSize: 14,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w500,
                                  height: 1.50,
                                ),
                              ),
                              Spacer(),
                              Image.asset('assets/images/dropIcon.png'),
                            ],
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Right container - Date (uses _rightSelectedDate)
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.transparent,
                            isScrollControlled: true,
                            builder: (_) {
                              return FractionallySizedBox(
                                heightFactor: 0.6,
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                  ),
                                  child: CustomCalendar(
                                    selectedDate: _rightSelectedDate,
                                    onDateSelected: (date) {
                                      setState(() {
                                        _rightSelectedDate = date;
                                      });
                                      Navigator.pop(context);
                                    },
                                    title: 'Select Date',
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          width: 44.width,
                          height: 6.height,
                          padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                          alignment: Alignment.centerLeft,
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(width: 1, color: Color(0xFF1F36C7)),
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Row(
                            children: [
                              Text(
                                DateFormat('d MMM yyyy').format(_rightSelectedDate),
                                style: const TextStyle(
                                  color: Color(0xFF48484A),
                                  fontSize: 14,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w500,
                                  height: 1.50,
                                ),
                              ),
                              Spacer(),
                              Image.asset('assets/images/dropIcon.png'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.height),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        builder: (_) {
                          return FractionallySizedBox(
                            heightFactor: 0.5, // Increased from 0.3
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                              ),
                              child: ListView.builder(
                                itemCount: allTeamAttendanceData.length,
                                itemBuilder: (context, index) {
                                  final teamMember = allTeamAttendanceData[index];
                                  return ListTile(
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 16), // align left
                                    title: Text(
                                      teamMember.name,
                                      textAlign: TextAlign.start, // center-left alignment
                                    ),
                                    onTap: () {
                                      setState(() {
                                        _selectedTeamMember = teamMember.name;
                                      });
                                      Navigator.pop(context);
                                    },
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                      height: 6.height,
                      alignment: Alignment.centerLeft,
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(width: 1, color: Color(0xFF1F36C7)),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(
                            _selectedTeamMember ?? 'Select Name',
                            style: const TextStyle(
                              color: Color(0xFF48484A),
                              fontSize: 14,
                              fontFamily: 'Fustat',
                              fontWeight: FontWeight.w500,
                              height: 1.50,
                            ),
                          ),
                          Spacer(),
                          Image.asset('assets/images/dropIcon.png'),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            else if (_selectedIndex == 1)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left, size: 35, color: DynamicColors.primaryColor),
                    onPressed: () {
                      setState(() {
                        _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1, 1);
                      });
                    },
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        DateFormat('MMMM yyyy').format(_selectedDate),
                        style: AppTextStyles.bodyText.copyWith(
                          color: DynamicColors.primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right, size: 35, color: DynamicColors.primaryColor),
                    onPressed: () {
                      setState(() {
                        _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1, 1);
                      });
                    },
                  ),
                ],
              ),

            SizedBox(height: 2.height),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.75, // Changed from mainAxisExtent to childAspectRatio
                ),
                padding: const EdgeInsets.only(bottom: 20),
                itemCount: itemCount,
                itemBuilder: (context, index) {
                  if (!isCM && _selectedIndex == 0) {
                    final TeamAttendanceModel teamMember = allTeamAttendanceData[index];
                    final bool hasError =
                        teamMember.locationStatus.isNotEmpty &&
                        teamMember.facialStatus.isNotEmpty &&
                        teamMember.attendenceStatus.isNotEmpty;
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: hasError ? const Color(0xFFFFBDBB) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // Profile image
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black, width: 1.5),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                teamMember.photo,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Member name directly below photo
                          Text(
                            teamMember.name,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: const Color(0xFF464892),
                              fontSize: 14,
                              fontFamily: 'Fustat',
                              fontWeight: FontWeight.w400,
                              height: 2,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          // Date
                          Text(
                            teamMember.date,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 12, color: Color(0xFF1C1C1E)),
                          ),
                          const SizedBox(height: 4),
                          // Time
                          Text(
                            teamMember.time,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 12, color: Color(0xFF1C1C1E)),
                          ),
                          if (teamMember.locationStatus.isNotEmpty &&
                              teamMember.facialStatus.isNotEmpty &&
                              teamMember.attendenceStatus.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              'Location: ${teamMember.locationStatus}',
                              style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 12, color: Color(0xFF1C1C1E)),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Facial: ${teamMember.facialStatus}',
                              style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 12, color: Color(0xFF1C1C1E)),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${teamMember.attendenceStatus} Attendence',
                              style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 12, color: Color(0xFF1C1C1E)),
                            ),
                          ],
                        ],
                      ),
                    );
                  } else {
                    final MyAttendenceModel myAttendance = allMyAttendenceData[index];
                    final bool hasError =
                        myAttendance.locationStatus.isNotEmpty &&
                        myAttendance.facialStatus.isNotEmpty &&
                        myAttendance.attendenceStatus.isNotEmpty;

                    return Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: hasError ? const Color(0xFFFFBDBB) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black, width: 1.5),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/user.jpg',
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                            ),
                          ),
                          SizedBox(height: .5.height),
                          Text(
                            index == 0 ? DateFormat('d MMM yyyy').format(DateTime.now()) : myAttendance.date,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFF464892),
                              fontSize: 14,
                              fontFamily: 'Fustat',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: .5.height),

                          Text('10:10 am', textAlign: TextAlign.center, style: AppTextStyles.bodysubtitleText),
                          SizedBox(height: .5.height),

                          if (hasError) ...[
                            Text('Location ${myAttendance.locationStatus}', style: AppTextStyles.bodysubtitleText),
                            SizedBox(height: .5.height),

                            Text('Facial ${myAttendance.facialStatus}', style: AppTextStyles.bodysubtitleText),
                            SizedBox(height: .5.height),

                            Text('${myAttendance.attendenceStatus} Attendence', style: AppTextStyles.bodysubtitleText),
                          ],
                        ],
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
