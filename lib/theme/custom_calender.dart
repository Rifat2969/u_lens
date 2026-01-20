// custom_calendar_widget.dart
// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';

class CustomCalendar extends StatefulWidget {
  final DateTime? selectedDate;
  final Function(DateTime)? onDateSelected;
  final String? title;

  const CustomCalendar({super.key, this.selectedDate, this.onDateSelected, this.title = 'SELECT DATE'});

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  DateTime _focusedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Text(widget.title!, style: AppTextStyles.appbarText.copyWith(color: DynamicColors.primaryColor)),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TableCalendar(
            focusedDay: _focusedDay,
            firstDay: DateTime(2020),
            lastDay: DateTime(2030),
            daysOfWeekHeight: 50,
            onPageChanged: (focusedDay) {
              setState(() {
                _focusedDay = focusedDay;
              });
            },
            calendarStyle: CalendarStyle(
              selectedDecoration: BoxDecoration(color: DynamicColors.primaryColor, shape: BoxShape.rectangle),
            ),
            calendarBuilders: CalendarBuilders(
              dowBuilder: (context, day) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  alignment: Alignment.center,
                  child: Text(DateFormat.E().format(day), style: TextStyle(color: DynamicColors.primaryColor)),
                );
              },
              defaultBuilder: (context, day, focusedDay) {
                if (day.month == _focusedDay.month && day.year == _focusedDay.year) {
                  return Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF2FF),
                      shape: BoxShape.rectangle,
                      border: Border.all(color: Colors.white, width: 1.8),
                    ),
                    alignment: Alignment.center,
                    child: Text('${day.day}', style: const TextStyle(color: Color(0xFF5482CC))),
                  );
                }
                return null;
              },
            ),
            headerStyle: const HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
              leftChevronIcon: Icon(Icons.chevron_left, size: 24),
              rightChevronIcon: Icon(Icons.chevron_right, size: 24),
              titleTextStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 18, color: DynamicColors.primaryColor),
            ),
            selectedDayPredicate: (day) => isSameDay(day, widget.selectedDate ?? DateTime.now()),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _focusedDay = focusedDay;
              });
              widget.onDateSelected?.call(selectedDay);
            },
          ),
        ),
      ],
    );
  }
}

/* // In your body
body: Padding(
  padding: const EdgeInsets.all(20),
  child: Column(
    children: [
      // Other widgets...
      Expanded(
        child: CustomCalendar(
          title: 'Choose a Date',
          onDateSelected: (selectedDate) {
            setState(() {
              _selectedDate = selectedDate;
            });
          },
        ),
      ),
    ],
  ),
),





*/
