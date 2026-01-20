import 'package:flutter/material.dart';
import 'package:ubl/auth/auth_service.dart';
import 'package:ubl/models/profile_models/payment_details_model.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/colors.dart';
import '../../theme/custom_padding.dart';
import 'payment_details_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final bool isFS = AuthService.isFS;

  late final List<PaymentDetailsModel> userPayment = (isFS ? allFSPaymentDetails : allCMPaymentDetails)
    ..sort((a, b) => b.paymentDate.compareTo(a.paymentDate));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Payment'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: ListView.builder(
          itemCount: userPayment.length,
          itemBuilder: (context, index) {
            final payment = userPayment[index];

            return Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentDetailsScreen(
                        workingMonth: payment.workingMonth,
                        totalPaymentAmount: payment.totalPaymentAmount,
                      ),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Expanded(
                      child: Text(payment.workingMonth, style: AppTextStyles.title, overflow: TextOverflow.ellipsis),
                    ),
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
                            text: payment.totalPaymentAmount
                                .toStringAsFixed(0)
                                .replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},'),
                            style: AppTextStyles.title,
                          ),
                        ],
                      ),
                      textAlign: TextAlign.right,
                    ),
                    /*
                    Text,
*/
                    const SizedBox(width: 10),
                    const Icon(Icons.arrow_forward_ios, color: DynamicColors.primaryColor),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
