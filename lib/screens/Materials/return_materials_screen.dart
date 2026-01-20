import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ubl/extention/number_exe.dart';

import '../../../models/materials_page_models/return_materials_model.dart';
import '../../../theme/colors.dart';
import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../../theme/text_styles.dart' show AppTextStyles;
import '../../models/attendence/location_data_model.dart';
import '../../theme/custom_padding.dart';

class ReturnMaterialsScreen extends StatefulWidget {
  const ReturnMaterialsScreen({super.key});

  static Widget allocatedProductColumn(List<ReturnMaterialsModel> products) {
    return Column(
      children: products.map((allocatedProducts) {
        return Container(
          padding: EdgeInsets.only(right: 20),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          margin: const EdgeInsets.only(bottom: 15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: 80,
                  height: 80,
                  color: Colors.white,
                  child: Image.asset('assets/images/Banner.jpg', fit: BoxFit.cover),
                ),
              ),
              SizedBox(width: 3.width),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    allocatedProducts.productName,
                    style: AppTextStyles.bodyText.copyWith(
                      color: DynamicColors.primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 0.5.height),
                  Text(allocatedProducts.productType, style: AppTextStyles.bodysubtitleText),
                ],
              ),
              const Spacer(),
              Text(allocatedProducts.value.toString(), style: AppTextStyles.secondaryText),
            ],
          ),
        );
      }).toList(),
    );
  }

  @override
  State<ReturnMaterialsScreen> createState() => _ReturnMaterialsScreenState();
}

class _ReturnMaterialsScreenState extends State<ReturnMaterialsScreen> with SingleTickerProviderStateMixin {
  LocationData? _selectedLocation;
  bool _isDropdownOpen = false;

  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    setState(() {
      _isDropdownOpen = !_isDropdownOpen;
      if (_isDropdownOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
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
              TextField(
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
                    borderSide: BorderSide(color: Color(0xFFBFBFBF)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: DynamicColors.primaryColor),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                        SizedBox(height: 3.height),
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
    return Scaffold(
      appBar: const CustomAppBar(title: 'Return Materials'),
      backgroundColor: DynamicColors.backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: DynamicPadding.bodyPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: _showLocationBottomSheet,
                child: Container(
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
                            ? AppTextStyles.secondarytitleText.copyWith(color: const Color(0xFFC9C9C9))
                            : AppTextStyles.secondarytitleText,
                      ),
                      const Icon(Icons.keyboard_arrow_down, color: Color(0xFFBFBFBF)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.height),

              Text('Allocated Products', style: AppTextStyles.bodyTitleText),
              SizedBox(height: 1.height),
              ReturnMaterialsScreen.allocatedProductColumn(returnMaterialsList),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(onPressed: () {}, text: "Return"),
      ),
    );
  }
}
