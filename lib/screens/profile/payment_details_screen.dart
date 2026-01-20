import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/profile_models/work_attendance_record_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../auth/auth_service.dart';
import '../../../models/profile_models/payment_details_model.dart'
    show allCMPaymentDetails, allFSPaymentDetails, PaymentDetailsModel;
import '../../../models/profile_models/variable_pay_details_model.dart';
import '../../theme/custom_padding.dart';

class PaymentDetailsScreen extends StatefulWidget {
  final String workingMonth;
  final double totalPaymentAmount;

  const PaymentDetailsScreen({super.key, required this.workingMonth, required this.totalPaymentAmount});

  @override
  State<PaymentDetailsScreen> createState() => _PaymentDetailsScreenState();
}

class _PaymentDetailsScreenState extends State<PaymentDetailsScreen> {
  List<PaymentDetailsModel> get _userPaymentDetails {
    return AuthService.isFS ? allFSPaymentDetails : allCMPaymentDetails;
  }

  WorkAttendanceRecordModel get _attendanceRecord {
    final index = allCMPaymentDetails.indexWhere((p) => p.workingMonth == widget.workingMonth);
    return allWorkAttendenceRecord[index];
  }

  PaymentDetailsModel get _currentPayment {
    return _userPaymentDetails.firstWhere((p) => p.workingMonth == widget.workingMonth);
  }

  List<VariablePayTableModel> get _variablePayTablesForMonth {
    // Sort the payment details in descending order
    final sortedPayments = _userPaymentDetails..sort((a, b) => b.paymentDate.compareTo(a.paymentDate));
    final index = sortedPayments.indexWhere((p) => p.workingMonth == widget.workingMonth);

    switch (index) {
      case 0:
        return variablePayTablesJun;
      case 1:
        return variablePayTablesMay;
      case 2:
        return variablePayTablesApr;
      case 3:
        return variablePayTablesMar;
      case 4:
        return variablePayTablesFeb;
      case 5:
        return variablePayTablesJan;
      default:
        return variablePayTablesJun; // fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.workingMonth),
      backgroundColor: DynamicColors.backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: DynamicPadding.bodyPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TOTAL PAYMENT
              Row(
                children: [
                  Text('Total payment', style: AppTextStyles.bodyTitleText),
                  const Spacer(),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '৳',
                          style: TextStyle(
                            color: const Color(0xFF464892),
                            fontSize: 16,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                            letterSpacing: 0.16,
                          ),
                        ),
                        TextSpan(
                          text: widget.totalPaymentAmount
                              .toStringAsFixed(0)
                              .replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},'),
                          style: AppTextStyles.title,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 1.height),
              Row(
                children: [
                  Text('Payment sent:', style: AppTextStyles.secondaryText),
                  const Spacer(),
                  Text(
                    DateFormat('d MMM yyyy').format(_currentPayment.paymentDate),
                    style: AppTextStyles.secondaryText,
                  ),
                ],
              ),
              SizedBox(height: 2.height),
              Container(
                padding: EdgeInsetsGeometry.symmetric(vertical: 15),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                      child: Text(
                        'Basic Salary',
                        style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                      ),
                    ),
                    const Divider(color: Color(0xFFB4CCF4)),

                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                      child: Column(
                        children: [
                          _buildRow('Total Absent', _attendanceRecord.totalAbsentDays.toString()),
                          _buildRow('Penalty Days', _attendanceRecord.penaltyDays.toString()),
                          _buildRow('Net Days for Basic', _attendanceRecord.payableDays.toString()),
                        ],
                      ),
                    ),

                    const Divider(color: Color(0xFFB4CCF4)),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          Text('Total Basic Salary', style: AppTextStyles.bodysubtitleText),
                          const Spacer(),
                          Text(
                            'BDT ${_currentPayment.totalBasicSalaryAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                            style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 2.height),
              Container(
                padding: EdgeInsetsGeometry.symmetric(vertical: 15),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                      child: Text(
                        'Total Allowance',
                        style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                      ),
                    ),
                    const Divider(color: Color(0xFFB4CCF4)),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                      child: Column(
                        children: [
                          _buildRow('Total Working Days', _attendanceRecord.totalWorkingDays.toString()),
                          _buildRow('Total Leave', _attendanceRecord.totalLeaveDays.toString()),
                          _buildRow('Total Absent', _attendanceRecord.totalAbsentDays.toString()),
                          _buildRow('Penalty Days', _attendanceRecord.penaltyDays.toString()),
                          _buildRow('Additional Working Days', _attendanceRecord.additionalWorkingDays.toString()),
                          _buildRow('Payable Days', _attendanceRecord.payableDays.toString()),
                        ],
                      ),
                    ),
                    const Divider(color: Color(0xFFB4CCF4)),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          Text('Total Travel Allowance', style: AppTextStyles.bodysubtitleText),
                          const Spacer(),
                          Text(
                            'BDT ${_currentPayment.totalTravelAllowance.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                            style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 2.height),
              Container(
                padding: EdgeInsetsGeometry.symmetric(vertical: 15),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            'Variable Pay',
                            style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                          ),
                          Row(
                            children: [
                              Text(
                                'Net Days for Variable Pay',
                                style: TextStyle(
                                  color: const Color(0xFF48484A),
                                  fontSize: 10,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w600,
                                  height: 2.80,
                                ),
                              ),
                              Spacer(),
                              Text(
                                '${_attendanceRecord.payableDays.toString()} Days ',
                                style: TextStyle(
                                  color: const Color(0xFF48484A),
                                  fontSize: 10,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w600,
                                  height: 2.80,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Divider(color: Color(0xFFB4CCF4)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        children: _variablePayTablesForMonth.map((table) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Title row OUTSIDE the table container
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${table.title} (${table.achievement})',
                                      style: const TextStyle(
                                        color: Color(0xFF48484A),
                                        fontSize: 10,
                                        fontFamily: 'Fustat',
                                        fontWeight: FontWeight.w600,
                                        height: 2.80,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Amount ${table.totalAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')} Tk',
                                    style: const TextStyle(
                                      color: Color(0xFF48484A),
                                      fontSize: 10,
                                      fontFamily: 'Fustat',
                                      fontWeight: FontWeight.w600,
                                      height: 2.80,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                margin: const EdgeInsets.only(top: 8),
                                padding: const EdgeInsets.symmetric(vertical: 0),
                                decoration: ShapeDecoration(
                                  color: table == _variablePayTablesForMonth.last
                                      ? const Color(0xFFFFBDBB)
                                      : Colors.white,
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(width: 1, color: Color(0xFF464892)),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // TABLE ROWS WITH DIVIDERS
                                          Row(
                                            children: [
                                              const Expanded(
                                                flex: 3,
                                                child: Text(
                                                  'Criteria',
                                                  style: TextStyle(
                                                    color: Color(0xFF464892),
                                                    fontSize: 10,
                                                    fontFamily: 'Fustat',
                                                    fontWeight: FontWeight.w600,
                                                    height: 2.80,
                                                  ),
                                                ),
                                              ),
                                              const Expanded(
                                                flex: 2,
                                                child: Text(
                                                  'Achievement',
                                                  style: TextStyle(
                                                    color: Color(0xFF464892),
                                                    fontSize: 10,
                                                    fontFamily: 'Fustat',
                                                    fontWeight: FontWeight.w600,
                                                    height: 2.80,
                                                  ),
                                                ),
                                              ),
                                              const Expanded(
                                                flex: 2,
                                                child: Text(
                                                  'Earned Amount',
                                                  textAlign: TextAlign.end,
                                                  style: TextStyle(
                                                    color: Color(0xFF464892),
                                                    fontSize: 10,
                                                    fontFamily: 'Fustat',
                                                    fontWeight: FontWeight.w600,
                                                    height: 2.80,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Divider(height: 1, thickness: 1, color: DynamicColors.primaryColor),
                                    ...List.generate(table.rows.length, (i) {
                                      final row = table.rows[i];
                                      return Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  flex: 4,
                                                  child: Text(
                                                    row.criteria,
                                                    style: const TextStyle(
                                                      color: Color(0xFF48484A),
                                                      fontSize: 10,
                                                      fontFamily: 'Fustat',
                                                      fontWeight: FontWeight.w600,
                                                      height: 1.40,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    row.achievement,
                                                    style: const TextStyle(
                                                      color: Color(0xFF48484A),
                                                      fontSize: 10,
                                                      fontFamily: 'Fustat',
                                                      fontWeight: FontWeight.w600,
                                                      height: 1.40,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    row.earnedAmount
                                                        .toStringAsFixed(0)
                                                        .replaceAllMapped(
                                                          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                                                          (m) => '${m[1]},',
                                                        ),
                                                    textAlign: TextAlign.center,
                                                    style: const TextStyle(
                                                      color: Color(0xFF48484A),
                                                      fontSize: 10,
                                                      fontFamily: 'Fustat',
                                                      fontWeight: FontWeight.w600,
                                                      height: 1.40,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Divider(height: 1, thickness: 1, color: DynamicColors.primaryColor),
                                        ],
                                      );
                                    }),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Row(
                                        children: [
                                          const Expanded(
                                            flex: 4,
                                            child: Text(
                                              'Total',
                                              style: TextStyle(
                                                color: Color(0xFF464892),
                                                fontSize: 10,
                                                fontFamily: 'Fustat',
                                                fontWeight: FontWeight.w600,
                                                height: 2.80,
                                              ),
                                            ),
                                          ),
                                          const Expanded(flex: 4, child: SizedBox()),
                                          Expanded(
                                            flex: 2,
                                            child: Text(
                                              '${table.totalAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')} Tk',
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                color: Color(0xFF464892),
                                                fontSize: 10,
                                                fontFamily: 'Fustat',
                                                fontWeight: FontWeight.w600,
                                                height: 2.80,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 1.height),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          Text(
                            'Total Variable Pay',
                            style: TextStyle(
                              color: const Color(0xFF48484A),
                              fontSize: 10,
                              fontFamily: 'Fustat',
                              fontWeight: FontWeight.w600,
                              height: 2.80,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${_currentPayment.totalTravelAllowance.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} Tk',
                            style: TextStyle(
                              color: const Color(0xFF48484A),
                              fontSize: 10,
                              fontFamily: 'Fustat',
                              fontWeight: FontWeight.w600,
                              height: 2.80,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 6.height),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(label, style: AppTextStyles.bodysubtitleText),
          const Spacer(),
          Text('$value Days', style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
