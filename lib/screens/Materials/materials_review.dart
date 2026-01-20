import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/custom_bottom_nav_Bar.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/materials_page_models/confirm_materials_model.dart';
import '../Inventory/my_inventory_screen.dart';

class MaterialsReview extends StatefulWidget {
  const MaterialsReview({super.key});

  @override
  State<MaterialsReview> createState() => _MaterialsReviewState();
}

class _MaterialsReviewState extends State<MaterialsReview> {
  @override
  Widget build(BuildContext context) {
    final townData = confirmMaterialsData.first;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 35.height),
            Container(
              width: 96,
              height: 96,
              padding: const EdgeInsets.all(28),
              decoration: ShapeDecoration(
                color: const Color(0xFFACF7B6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(52)),
              ),
              child: Icon(Icons.check_rounded, size: 40, color: const Color(0xFF347C37)),
            ),
            SizedBox(height: 3.height),

            // Title
            Text(
              'Below items have been added to your inventory:',
              style: AppTextStyles.title.copyWith(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            SizedBox(height: 2.height),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: townData.items.length,
                  itemBuilder: (context, index) {
                    final item = townData.items[index];

                    return Row(
                      children: [
                        // Bullet point
                        Container(
                          width: 5,
                          height: 5,
                          margin: EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle),
                        ),

                        // Item name
                        Text(
                          item.name,
                          style: const TextStyle(
                            color: Color(0xFF1C1C1E),
                            fontSize: 14,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        // Allocated value
                        Text(' - ${item.allocated}', style: AppTextStyles.secondarytitleText),
                      ],
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 3.height),

            Row(
              children: [
                Expanded(
                  child: CustomButtonStyles.whiteHalfButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const MyInventoryScreen()));
                    },
                    text: 'Check my inventory',
                  ),
                ),
                SizedBox(width: 2.width),
                Expanded(
                  child: CustomButtonStyles.blueHalfButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const CustomBottomNavBar()),
                        (route) => false,
                      );
                    },
                    text: 'Done',
                  ),
                ),
              ],
            ),
            SizedBox(height: 3.height),
          ],
        ),
      ),
    );
  }
}
