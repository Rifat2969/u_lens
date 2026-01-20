// In receive_materials_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/materials_page_models/receive_materials_model.dart';
import 'package:ubl/screens/Materials/receive_confirm_screen.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/attendence/location_data_model.dart';
import '../../models/visit_call_models/POSM_category_model.dart';
import '../../theme/custom_padding.dart';

class ReceiveMaterialsScreen extends StatefulWidget {
  const ReceiveMaterialsScreen({super.key});

  @override
  State<ReceiveMaterialsScreen> createState() => _ReceiveMaterialsScreenState();
}

class _ReceiveMaterialsScreenState extends State<ReceiveMaterialsScreen> {
  LocationData? _selectedLocation;
  final Map<String, int> _itemQuantities = {};

  int _getQuantity(int categoryIndex, int itemIndex) {
    String key = '$categoryIndex-$itemIndex';
    return _itemQuantities[key] ?? 0;
  }

  void _updateQuantity(int categoryIndex, int itemIndex, int newQuantity) {
    String key = '$categoryIndex-$itemIndex';
    setState(() {
      _itemQuantities[key] = newQuantity;
    });
  }

  void _showLocationBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: EdgeInsetsGeometry.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Select Area', style: AppTextStyles.bodyTitleText),
              SizedBox(height: 3.height),
              SizedBox(
                width: 100.width,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search Area',
                    hintStyle: TextStyle(color: Color(0xFFC9C9C9)),
                    prefixIcon: SvgPicture.asset(
                      'assets/svg_icons/search.svg',
                      height: 20,
                      width: 20,
                      fit: BoxFit.scaleDown,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: DynamicColors.primaryColor),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: allLocationsData.length,
                  itemBuilder: (context, index) {
                    var loc = allLocationsData[index];
                    return Row(
                      children: [
                        SvgPicture.asset(
                          'assets/svg_icons/MapPin.svg',
                          height: 20,
                          width: 20,
                          color: Color(0xFF5582CC),
                        ),
                        SizedBox(width: 12),
                        InkWell(
                          onTap: () {
                            setState(() {
                              _selectedLocation = loc;
                            });
                            Navigator.pop(context);
                          },
                          child: Text(loc.name, style: AppTextStyles.secondaryText.copyWith(color: Color(0xFF48484A))),
                        ),
                        SizedBox(height: 4.height),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: DynamicPadding.bodyPadding,
      child: Column(
        children: [
          // The main scrollable list with bounded height
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: allPOSMCategoriesWithItems.length,
              itemBuilder: (context, categoryIndex) {
                final category = allPOSMCategoriesWithItems[categoryIndex];
                final isFirstCategory = categoryIndex == 0;

                return Container(
                  margin: EdgeInsets.only(bottom: 3.height),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Date
                      if (categoryIndex == 0) ...[
                        Text('Date', style: AppTextStyles.bodyTitleText),
                        SizedBox(height: 1.height),
                        Container(
                          width: 100.width,
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              side: BorderSide(width: 1, color: const Color(0xFFBFBFBF)),
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text(
                              '${DateTime.now().day.toString().padLeft(2, '0')} '
                              '${['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'][DateTime.now().month - 1]} '
                              '${DateTime.now().year}',
                              style: AppTextStyles.bodyText,
                            ),
                          ),
                        ),
                        SizedBox(height: 2.height),
                        Text('Town Name', style: AppTextStyles.bodyTitleText),
                        SizedBox(height: 1.height),
                        GestureDetector(
                          onTap: _showLocationBottomSheet,
                          child: Container(
                            width: 100.width,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(width: 1, color: Color(0xFFBFBFBF)),
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _selectedLocation?.name ?? 'Select Area',
                                  style: _selectedLocation == null
                                      ? AppTextStyles.bodyText.copyWith(color: const Color(0xFFC9C9C9))
                                      : AppTextStyles.bodyText,
                                ),
                                const Icon(Icons.keyboard_arrow_down, color: Color(0xFFBFBFBF)),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 2.height),
                      ],
                      Padding(
                        padding: EdgeInsets.only(bottom: 1.height),
                        child: Text(
                          category.categoryName,
                          style: AppTextStyles.bodyTitleText.copyWith(
                            color: DynamicColors.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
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
                            child: Container(
                              padding: EdgeInsetsGeometry.all(10),
                              decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(child: Text(item.itemName, style: AppTextStyles.bodyText)),
                                      SizedBox(width: 15.width),

                                      Text('Pending: 100'),
                                      SizedBox(width: 10),

                                      Text('Balance: 12'),
                                    ],
                                  ),
                                  SizedBox(height: 1.height),
                                  Row(
                                    children: [
                                      Text('Received', style: AppTextStyles.secondaryText),
                                      Spacer(),
                                      Container(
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
                                              child: Center(
                                                child: Text(
                                                  currentQuantity.toString(),
                                                  style: AppTextStyles.secondaryText.copyWith(
                                                    color: Color(0xFF0F0E0E),
                                                    fontSize: 18,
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
                                    ],
                                  ),
                                  SizedBox(height: 1.height),
                                  Row(
                                    children: [
                                      Text('Damaged', style: AppTextStyles.secondaryText),
                                      Spacer(),
                                      Container(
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
                                                onTap: () {},
                                                child: Center(child: Icon(Icons.remove, size: 24)),
                                              ),
                                            ),
                                            Expanded(
                                              child: Center(
                                                child: Text(
                                                  '0',
                                                  style: AppTextStyles.secondaryText.copyWith(
                                                    color: Color(0xFF0F0E0E),
                                                    fontSize: 18,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: GestureDetector(
                                                onTap: () {},
                                                child: Center(child: Icon(Icons.add, size: 24)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 1.height),
                                  Row(
                                    children: [
                                      Text('Lost', style: AppTextStyles.secondaryText),
                                      Spacer(),
                                      Container(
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
                                                onTap: () {},
                                                child: Center(child: Icon(Icons.remove, size: 24)),
                                              ),
                                            ),
                                            Expanded(
                                              child: Center(
                                                child: Text(
                                                  '0',
                                                  style: AppTextStyles.secondaryText.copyWith(
                                                    color: Color(0xFF0F0E0E),
                                                    fontSize: 18,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: GestureDetector(
                                                onTap: () {},
                                                child: Center(child: Icon(Icons.add, size: 24)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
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
          Padding(
            padding: EdgeInsets.only(left: 0, right: 0, bottom: MediaQuery.of(context).padding.bottom, top: 10),
            child: CustomButtonStyles.fullButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReceiveConfirmScreen(allocatedProducts: receiveMaterialsList),
                  ),
                );
              },
              text: "Continue",
            ),
          ),
        ],
      ),
    );
  }
}
