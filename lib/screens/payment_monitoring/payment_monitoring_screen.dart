import 'package:flutter/material.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../extention/number_exe.dart';
import '../../models/payment_monitoring/basic_salary_details_model.dart';
import '../../models/payment_monitoring/salary_model.dart';
import '../../models/payment_monitoring/total_allowance_model.dart';
import '../../models/variable_pay_model.dart';
import '../../theme/custom_calender.dart';

class PaymentMonitoringScreen extends StatefulWidget {
  const PaymentMonitoringScreen({super.key});

  @override
  State<PaymentMonitoringScreen> createState() => _PaymentMonitoringScreenState();
}

class _PaymentMonitoringScreenState extends State<PaymentMonitoringScreen> {
  int _selectedIndex = 0;
  int? _expandedIndex;
  int? _expandedAllowanceIndex;
  int? _expandedVariablePayIndex;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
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
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        decoration: ShapeDecoration(
          color: (isSelected ? DynamicColors.primaryColor : Colors.white),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(label, style: TextStyle(color: (isSelected ? Colors.white : DynamicColors.primaryColor))),
      ),
    );
  }

  Widget _buildSalaryTable() {
    final cellTextStyle = AppTextStyles.bodysubtitleText.copyWith(fontSize: 8, color: Colors.black);
    final headerTextStyle = AppTextStyles.bodysubtitleText.copyWith(
      fontSize: 8,
      color: DynamicColors.primaryColor,
      fontWeight: FontWeight.w600,
    );

    final List<String> headerTitles = ['Month', 'Basic', 'TA', 'Variable', 'Mobile', 'Bonus', 'Total', 'Received'];

    return SingleChildScrollView(
      child: Column(
        children: [
          Row(
            children: headerTitles.map((title) {
              return Expanded(
                flex: 1,
                child: Text(title, style: headerTextStyle, textAlign: TextAlign.center),
              );
            }).toList(),
          ),
          const SizedBox(height: 7),
          ...salaryData.asMap().entries.map((entry) {
            final index = entry.key;
            final salary = entry.value;
            final isExpanded = _expandedIndex == index;
            final isAllowanceExpanded = _expandedAllowanceIndex == index;
            final isVariablePayExpanded = _expandedVariablePayIndex == index;

            return Column(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _expandedIndex = _expandedIndex == index ? null : index;
                      _expandedAllowanceIndex = null;
                      _expandedVariablePayIndex = null;
                    });
                  },
                  child: Container(
                    height: 5.5.height,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(salary.month, style: cellTextStyle, textAlign: TextAlign.center),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            salary.basic.toStringAsFixed(0),
                            style: cellTextStyle,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(salary.ta.toStringAsFixed(0), style: cellTextStyle, textAlign: TextAlign.center),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            salary.variable.toStringAsFixed(0),
                            style: cellTextStyle,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            salary.mobile.toStringAsFixed(0),
                            style: cellTextStyle,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            salary.bonus.toStringAsFixed(0),
                            style: cellTextStyle,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            salary.total.toStringAsFixed(0),
                            style: cellTextStyle.copyWith(fontWeight: FontWeight.w600),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Container(
                            margin: const EdgeInsets.only(right: 5, left: 4),
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: salary.received ? const Color(0xFFACF7B6) : Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              salary.received ? 'Yes' : 'No',
                              style: cellTextStyle.copyWith(
                                fontWeight: FontWeight.w600,
                                color: salary.received ? Colors.green : Colors.orange,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                AnimatedSize(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topCenter,
                  child: isExpanded
                      ? Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: _buildSalaryDetailsContainer(salary.month),
                        )
                      : const SizedBox.shrink(),
                ),

                AnimatedSize(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topCenter,
                  child: isAllowanceExpanded
                      ? Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: _buildAllowanceDetailsContainer(salary.month),
                        )
                      : const SizedBox.shrink(),
                ),

                AnimatedSize(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topCenter,
                  child: isVariablePayExpanded
                      ? Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: _buildVariablePayContainer(salary.month),
                        )
                      : const SizedBox.shrink(),
                ),

                if (isExpanded)
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _expandedAllowanceIndex = _expandedAllowanceIndex == index ? null : index;
                              _expandedVariablePayIndex = null;
                            });
                          },
                          child: Container(
                            height: 4.height,
                            margin: const EdgeInsets.only(right: 2, top: 4, bottom: 4),
                            padding: const EdgeInsets.all(12),
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Travel Allowance',
                                  style: AppTextStyles.bodysubtitleText.copyWith(
                                    fontSize: 8,
                                    color: DynamicColors.primaryColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  isAllowanceExpanded ? Icons.expand_less : Icons.expand_more,
                                  color: DynamicColors.primaryColor,
                                  size: 14,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _expandedVariablePayIndex = _expandedVariablePayIndex == index ? null : index;
                              _expandedAllowanceIndex = null;
                            });
                          },
                          child: Container(
                            height: 4.height,
                            margin: const EdgeInsets.only(left: 2, top: 4, bottom: 4),
                            padding: const EdgeInsets.all(12),
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Variable Pay',
                                  style: AppTextStyles.bodysubtitleText.copyWith(
                                    fontSize: 8,
                                    color: DynamicColors.primaryColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  isVariablePayExpanded ? Icons.expand_less : Icons.expand_more,
                                  color: DynamicColors.primaryColor,
                                  size: 14,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSalaryDetailsContainer(String month) {
    final basicDetails = basicSalaryDetailsData.firstWhere(
      (detail) => detail.month == month,
      orElse: () => basicSalaryDetailsData.first,
    );

    return Container(
      width: 100.width,
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Basic Salary',
            style: AppTextStyles.bodysubtitleText.copyWith(
              fontSize: 10,
              color: DynamicColors.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),
          Divider(color: Colors.grey.shade300, thickness: 1),
          const SizedBox(height: 12),

          Column(
            children: [
              _buildDetailRow('Total Absent', '${basicDetails.totalAbsentDays} days'),
              const SizedBox(height: 8),
              _buildDetailRow('Penalty Days', '${basicDetails.penaltyDays} days'),
              const SizedBox(height: 8),
              _buildDetailRow('Net Days for Basic', '${basicDetails.netDaysForBasic} days'),
            ],
          ),

          const SizedBox(height: 12),
          Divider(color: Colors.grey.shade300, thickness: 1),
          const SizedBox(height: 12),

          _buildDetailRow('Total Basic Salary', 'BDT ${basicDetails.totalBasicSalary.toStringAsFixed(0)}'),
        ],
      ),
    );
  }

  Widget _buildAllowanceDetailsContainer(String month) {
    final allowanceDetails = totalAllowanceData.firstWhere(
      (detail) => detail.month == month,
      orElse: () => totalAllowanceData.first,
    );

    return Container(
      width: 100.width,
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Travel Allowance',
            style: AppTextStyles.bodysubtitleText.copyWith(
              fontSize: 10,
              color: DynamicColors.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),
          Divider(color: Colors.grey.shade300, thickness: 1),
          const SizedBox(height: 12),

          Column(
            children: [
              _buildDetailRow('Total Working Days', '${allowanceDetails.totalWorkingDays} days'),
              const SizedBox(height: 8),
              _buildDetailRow('Total Leave', '${allowanceDetails.totalLeave} days'),
              const SizedBox(height: 8),
              _buildDetailRow('Total Absent', '${allowanceDetails.totalAbsent} days'),
              const SizedBox(height: 8),
              _buildDetailRow('Penalty Days', '${allowanceDetails.penaltyDays} days'),
              const SizedBox(height: 8),
              _buildDetailRow('Additional Working Days', '${allowanceDetails.additionalWorkingDays} days'),
              const SizedBox(height: 8),
              _buildDetailRow('Payable Days', '${allowanceDetails.payableDays} days'),
            ],
          ),

          const SizedBox(height: 12),
          Divider(color: Colors.grey.shade300, thickness: 1),
          const SizedBox(height: 12),

          _buildDetailRow('Total Travel Allowance', 'BDT ${allowanceDetails.totalTravelAllowance.toStringAsFixed(0)}'),
        ],
      ),
    );
  }

  Widget _buildVariablePayContainer(String month) {
    final variablePay = variablePayData.firstWhere((data) => data.month == month, orElse: () => variablePayData.first);

    return Container(
      width: 100.width,
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...variablePay.charts.asMap().entries.map((chartEntry) {
            final chartIndex = chartEntry.key;
            final chart = chartEntry.value;

            return Column(
              children: [
                _buildSingleChart(chart),

                if (chartIndex < variablePay.charts.length - 1) ...[
                  const SizedBox(height: 8),
                  Divider(color: Colors.grey.shade300, thickness: 1),
                  const SizedBox(height: 8),
                ],
              ],
            );
          }),

          const SizedBox(height: 12),

          Divider(color: Colors.grey.shade300, thickness: 1),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Variable Pay',
                style: AppTextStyles.bodysubtitleText.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: DynamicColors.primaryColor,
                ),
              ),
              Text(
                'BDT ${variablePay.totalEarnedAmount.toStringAsFixed(0)}',
                style: AppTextStyles.bodysubtitleText.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: DynamicColors.primaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSingleChart(VariablePayChart chart) {
    double totalEarnedAmount = chart.criteria.fold(0, (sum, c) => sum + c.earnedAmount);

    return Container(
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: DynamicColors.primaryColor),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Text(
                    'Criteria',
                    style: AppTextStyles.bodysubtitleText.copyWith(
                      fontSize: 8,
                      color: DynamicColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Achievement',
                    style: AppTextStyles.bodysubtitleText.copyWith(
                      fontSize: 8,
                      color: DynamicColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Earned Amount',
                    style: AppTextStyles.bodysubtitleText.copyWith(
                      fontSize: 8,
                      color: DynamicColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

          Divider(color: DynamicColors.primaryColor),

          Column(
            children: chart.criteria.map((criteria) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 4,
                          child: Text(
                            criteria.criteriaName,
                            style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 8, color: Colors.black87),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            '${criteria.achievement.toStringAsFixed(0)}%',
                            style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 8, fontWeight: FontWeight.w600),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'BDT ${criteria.earnedAmount.toStringAsFixed(0)}',
                            style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 8, fontWeight: FontWeight.w600),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(color: DynamicColors.primaryColor),
                ],
              );
            }).toList(),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: [
                Expanded(
                  flex: 6,
                  child: Text(
                    'Total',
                    style: AppTextStyles.bodysubtitleText.copyWith(
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'BDT ${totalEarnedAmount.toStringAsFixed(0)}',
                    style: AppTextStyles.bodysubtitleText.copyWith(
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 10, color: Colors.black87)),
        Text(value, style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 10, fontWeight: FontWeight.w600)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Payment',
        actionIcon: Image.asset('assets/images/calender.png', height: 28),
        onActionPressed: () {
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
                    title: 'SELECT DATE',
                    onDateSelected: (selectedDate) {
                      Navigator.pop(context);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            Container(
              width: 95.width,
              clipBehavior: Clip.antiAlias,
              padding: const EdgeInsets.all(7),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              ),
              child: Row(
                children: [
                  _buildToggle(0, "Merchandiser Salary\n       Evaluation"),
                  _buildToggle(1, "My Salary\n   Status"),
                ],
              ),
            ),

            SizedBox(height: 3.height),
            Expanded(child: _buildSalaryTable()),
          ],
        ),
      ),
    );
  }
}
