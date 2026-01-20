// ignore_for_file: deprecated_member_use, file_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/visit_call_models/store_details_model.dart';
import 'package:ubl/screens/visit_call/share_of_POSM.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../models/visit_call_models/POSM_category_model.dart' show allPOSMCategoriesWithItems;
import '../../../theme/colors.dart';
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../theme/custom_padding.dart';

class POSMCategoriesScreen extends StatefulWidget {
  final StoreDetailsModel store;

  const POSMCategoriesScreen({super.key, required this.store});

  @override
  State<POSMCategoriesScreen> createState() => _POSMCategoriesScreenState();
}

class _POSMCategoriesScreenState extends State<POSMCategoriesScreen> {
  final Map<String, int> _itemQuantities = {};

  int _getQuantity(int categoryIndex, int itemIndex) {
    String key = '$categoryIndex-$itemIndex';
    return _itemQuantities[key] ?? 0;
  }

  Future<void> _showPhotoPreview(ImageProvider imageProvider) async {
    await showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image(image: imageProvider, fit: BoxFit.contain),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.check, color: Colors.green, size: 28),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _updateQuantity(int categoryIndex, int itemIndex, int newQuantity) {
    String key = '$categoryIndex-$itemIndex';
    setState(() {
      _itemQuantities[key] = newQuantity;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Share Of POSM"),
      backgroundColor: Colors.white,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
              width: 100.width,
              height: 4.height,
              decoration: ShapeDecoration(
                color: const Color(0xFFB4CCF4),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Row(
                children: [
                  SvgPicture.asset('assets/svg_icons/exclamatory.svg'),
                  SizedBox(width: 5),
                  Text(
                    '* = Fixed/Maximum',
                    style: TextStyle(
                      color: const Color(0xFF464892),
                      fontSize: 12,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.cancel_outlined, size: 20, color: Colors.black54),
                ],
              ),
            ),

            SizedBox(height: 1.height),
            Expanded(
              child: ListView.builder(
                itemCount: allPOSMCategoriesWithItems.length,
                itemBuilder: (context, categoryIndex) {
                  final category = allPOSMCategoriesWithItems[categoryIndex];
                  final isFirstCategory = categoryIndex == 0;

                  return Container(
                    margin: EdgeInsets.only(bottom: 3.height),
                    child: Column(
                      children: [
                        // Category header - Different for first vs other categories
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.only(bottom: 1.height),
                          child: Row(
                            children: [
                              // Category name column
                              Expanded(
                                flex: 4,
                                child: Text(
                                  category.categoryName,
                                  style: AppTextStyles.bodyTitleText.copyWith(
                                    color: DynamicColors.primaryColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              // Balance column header - only for first category
                              Expanded(
                                flex: 3,
                                child: isFirstCategory
                                    ? Text("Balance", textAlign: TextAlign.center, style: AppTextStyles.bodyTitleText)
                                    : SizedBox(),
                              ),
                              // Using column header - only for first category
                              Expanded(
                                flex: 3,
                                child: isFirstCategory
                                    ? Text("Using", textAlign: TextAlign.center, style: AppTextStyles.bodyTitleText)
                                    : SizedBox(),
                              ),
                            ],
                          ),
                        ),

                        // Items for this category
                        Column(
                          children: List.generate(category.items.length, (itemIndex) {
                            final item = category.items[itemIndex];
                            final currentQuantity = _getQuantity(categoryIndex, itemIndex);

                            return Container(
                              padding: EdgeInsets.symmetric(vertical: 1.height),
                              decoration: BoxDecoration(
                                border: itemIndex < category.items.length - 1
                                    ? Border(bottom: BorderSide(color: Colors.grey.shade200))
                                    : null,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  // Item name and image column
                                  Expanded(
                                    flex: 4,
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(6),
                                          child: GestureDetector(
                                            onTap: () async {
                                              await _showPhotoPreview(AssetImage(item.sampleImage));
                                            },
                                            child: Image.asset(
                                              item.sampleImage,
                                              width: 24,
                                              height: 24,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 2.width),
                                        Flexible(
                                          child: Text(
                                            item.itemName,
                                            style: AppTextStyles.secondaryText.copyWith(color: Color(0xFF0F0E0E)),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Balance value
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      item.value,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.secondaryText.copyWith(color: Color(0xFF0F0E0E)),
                                    ),
                                  ),

                                  // Using (quantity selector)
                                  Expanded(
                                    flex: 3,
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Container(
                                        width: 26.width,
                                        height: 4.8.height,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFEAF2FF),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: GestureDetector(
                                                onTap: () {
                                                  if (currentQuantity > 0) {
                                                    _updateQuantity(categoryIndex, itemIndex, currentQuantity - 1);
                                                  }
                                                },
                                                child: Center(child: Icon(Icons.remove, size: 24)),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                color: Color(0xFFEAF2FF),
                                                child: Center(
                                                  child: TextField(
                                                    controller: TextEditingController(text: currentQuantity.toString()),
                                                    keyboardType: TextInputType.numberWithOptions(
                                                      decimal: false,
                                                      signed: false,
                                                    ),
                                                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                                    textAlign: TextAlign.center,
                                                    style: AppTextStyles.secondaryText.copyWith(
                                                      color: Color(0xFF0F0E0E),
                                                    ),
                                                    onChanged: (value) {
                                                      final intVal = int.tryParse(value) ?? 0;
                                                      _updateQuantity(categoryIndex, itemIndex, intVal);
                                                    },
                                                    decoration: const InputDecoration(
                                                      border: InputBorder.none,
                                                      isDense: true,
                                                      contentPadding: EdgeInsets.zero,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: GestureDetector(
                                                onTap: () {
                                                  _updateQuantity(categoryIndex, itemIndex, currentQuantity + 1);
                                                },
                                                child: Center(child: Icon(Icons.add, size: 24)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 30),
        child: CustomButtonStyles.fullButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => ShareOfPOSMScreen(store: widget.store)));
          },
          text: "Continue",
        ),
      ),
    );
  }
}
