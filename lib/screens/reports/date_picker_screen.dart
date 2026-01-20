// ignore_for_file: depend_on_referenced_packages
import 'package:flutter/material.dart';
import 'package:ubl/theme/custom_appBar.dart';

import '../../../theme/custom_calender.dart';

class DatePickerScreen extends StatefulWidget {
  const DatePickerScreen({super.key});

  @override
  State<DatePickerScreen> createState() => _DatePickerScreenState();
}

class _DatePickerScreenState extends State<DatePickerScreen> {
  DateTime? _selectedDate;

  void _openDatePickerBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.6, // bottom sheet covers 90% of screen
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: SafeArea(
              child: CustomCalendar(
                title: 'Choose a Date',
                selectedDate: _selectedDate,
                onDateSelected: (selectedDate) {
                  setState(() => _selectedDate = selectedDate);
                  Navigator.pop(context); // close sheet after selection
                },
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Select Date'),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _openDatePickerBottomSheet(context),
          child: Text(_selectedDate == null ? 'Select Date' : 'Selected: ${_selectedDate!.toLocal()}'.split(' ')[0]),
        ),
      ),
    );
  }
}
