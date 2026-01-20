import 'package:flutter/material.dart';

import '../extention/number_exe.dart';
import 'custom_buttons.dart';

class CustomMonthSelector extends StatefulWidget {
  final DateTime? selectedMonth;
  final Function(DateTime)? onMonthSelected;
  final String? title;

  const CustomMonthSelector({super.key, this.selectedMonth, this.onMonthSelected, this.title = 'SELECT MONTH'});
  @override
  State<CustomMonthSelector> createState() => _CustomMonthSelectorState();
}

class _CustomMonthSelectorState extends State<CustomMonthSelector> {
  late DateTime _selectedMonth;
  late int _selectedYear;

  final List<String> months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

  List<int> years = [];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedMonth = widget.selectedMonth ?? DateTime(now.year, now.month, 1);
    _selectedYear = _selectedMonth.year;

    final currentYear = now.year;
    years = List.generate(11, (index) => currentYear - 5 + index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.height,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title!,
                style: TextStyle(
                  color: const Color(0xFF464892),
                  fontSize: 20,
                  fontFamily: 'Archivo',
                  fontWeight: FontWeight.w600,
                  height: 1.08,
                  letterSpacing: 0.20,
                ),
              ),
              DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _selectedYear,
                  icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF5482CC), size: 24),
                  style: TextStyle(
                    color: const Color(0xFF464892),
                    fontSize: 14,
                    fontFamily: 'Fustat',
                    fontWeight: FontWeight.w400,
                    height: 1.43,
                    letterSpacing: 0.25,
                  ),
                  onChanged: (int? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedYear = newValue;
                        _selectedMonth = DateTime(_selectedYear, _selectedMonth.month);
                      });
                    }
                  },
                  items: years.map<DropdownMenuItem<int>>((int value) {
                    return DropdownMenuItem<int>(
                      value: value,
                      child: Text(
                        '$value',
                        style: const TextStyle(
                          color: Color(0xFF5482CC),
                          fontSize: 16,
                          fontFamily: 'Fustat',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.only(top: 20, right: 10, left: 10, bottom: 10),
            decoration: ShapeDecoration(
              color: Colors.white,
              shadows: const [
                BoxShadow(color: Color(0x14000000), blurRadius: 4, offset: Offset(0, 2), spreadRadius: 0),
              ],
              shape: RoundedRectangleBorder(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                side: const BorderSide(color: Color(0xFFE6E0E9), width: 1),
              ),
            ),

            child: GridView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // 4 columns
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.8,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                final monthNumber = index + 1;
                final isSelected = _selectedYear == _selectedMonth.year && monthNumber == _selectedMonth.month;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMonth = DateTime(_selectedYear, monthNumber);
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    height: 10,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(1000),
                        side: isSelected ? const BorderSide(width: 1, color: Color(0xFF464892)) : BorderSide.none,
                      ),
                    ),
                    child: Text(
                      months[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isSelected ? const Color(0xFF464892) : const Color(0xFF5482CC),
                        fontSize: 14,
                        fontFamily: 'Fustat',
                        fontWeight: FontWeight.w400,
                        height: 1.43,
                        letterSpacing: 0.25,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 30),

          Row(
            children: [
              Expanded(
                child: CustomButtonStyles.whiteHalfButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  text: 'Cancel',
                  borderColor: Color(0xFFEAF2FF),
                ),
              ),
              SizedBox(width: 2.width),
              Expanded(
                child: CustomButtonStyles.blueHalfButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  text: 'Ok',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
