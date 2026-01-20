// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/visit_call_models/product_category_model.dart';
import 'package:ubl/models/visit_call_models/store_details_model.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../theme/colors.dart';
import '../../../utils/image_picker_utils.dart';
import '../../category_repository.dart';
import '../../theme/custom_padding.dart';

class CategoryShelfDisplayScreen extends StatefulWidget {
  final StoreDetailsModel store;

  const CategoryShelfDisplayScreen({super.key, required this.store});

  @override
  State<CategoryShelfDisplayScreen> createState() => _CategoryShelfDisplayScreenState();
}

class _CategoryShelfDisplayScreenState extends State<CategoryShelfDisplayScreen> {
  final CategoryRepository _repo = CategoryRepository();

  List<ProductCategoryModel> _categories = [];

  late Map<int, File?> _actualImages;
  final Map<int, String?> _selectedRemarks = {};

  final List<String> _remarksList = ["Remarks 1", "Remarks 2", "Remarks 3", "Remarks 4", "Remarks 5"];

  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _actualImages = {};
    _initData();
  }

  Future<void> _initData() async {
    try {
      final data = await _repo.fetchCategories();
      setState(() {
        _categories = data.isNotEmpty ? data : ProductCategoryModel.dummyList();
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _categories = ProductCategoryModel.dummyList();
        _loading = false;
      });
    }
  }

  Future<void> _showPhotoPreview(File image, bool isOutside) async {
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
              child: Image.file(image, fit: BoxFit.contain),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Red Retake Button (left)
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                  child: IconButton(
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.refresh, color: Colors.red, size: 28),
                  ),
                ),
                SizedBox(width: 32),
                // Green Tick Button (right)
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

  Future<void> _uploadAll() async {
    for (var cat in _categories) {
      final file = _actualImages[cat.id];
      if (file != null) {
        await _repo.uploadActualImage(categoryId: cat.id, file: file, remarks: _selectedRemarks[cat.id]);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Category Shelf Display"),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.2.height),
              Column(
                children: _categories.isEmpty
                    ? [const Center(child: Text("No categories loaded"))]
                    : _categories.map((category) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Container(
                            padding: const EdgeInsets.all(15),
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text('Category: ${category.name}(${category.type})', style: AppTextStyles.bodyText),
                                    const Spacer(),
                                    Text(
                                      category.validationPeriod ?? "Nov-Jan '25",
                                      style: AppTextStyles.secondaryText.copyWith(color: const Color(0xFF626265)),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 2.height),

                                // SAMPLE DISPLAY WITH LOADING
                                Stack(
                                  children: [
                                    Container(
                                      width: 100.width,
                                      height: 20.height,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: const Color(0xFFEAF2FF),
                                      ),
                                      child: _loading
                                          ? const Center(child: CircularProgressIndicator())
                                          : (category.sampleDisplay != null && category.sampleDisplay!.isNotEmpty
                                                ? ClipRRect(
                                                    borderRadius: BorderRadius.circular(15),
                                                    child: Image.network(category.sampleDisplay!, fit: BoxFit.cover),
                                                  )
                                                : Image.asset('assets/images/Banner.jpg', fit: BoxFit.cover)),
                                    ),
                                    Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: ShapeDecoration(
                                          color: const Color(0xFFFFE57F),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
                                        ),
                                        child: Text(
                                          'Sample Image',
                                          style: AppTextStyles.bodysubtitleText.copyWith(
                                            color: const Color(0xFF4C2800),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 2.height),

                                Center(
                                  child: Stack(
                                    children: [
                                      InkWell(
                                        onTap: () async {
                                          final File? image = await ImagePickerUtils.showImageSourceBottomSheet(
                                            context,
                                          );
                                          if (image != null) {
                                            setState(() {
                                              _actualImages[category.id] = image;
                                            });
                                          }
                                        },
                                        child: Container(
                                          width: _actualImages[category.id] != null ? 100.width : 25.height,
                                          height: 25.height,
                                          decoration: ShapeDecoration(
                                            color: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              side: _actualImages[category.id] == null
                                                  ? const BorderSide(width: 1, color: Color(0xFF464892))
                                                  : BorderSide.none,
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                          ),
                                          child: _actualImages[category.id] != null
                                              ? GestureDetector(
                                                  onTap: () async {
                                                    await _showPhotoPreview(
                                                      _actualImages[category.id]!,
                                                      true,
                                                    ); // assuming true for isOutside
                                                  },
                                                  child: ClipRRect(
                                                    borderRadius: BorderRadius.circular(8),
                                                    child: Image.file(_actualImages[category.id]!, fit: BoxFit.cover),
                                                  ),
                                                )
                                              : Center(child: SvgPicture.asset('assets/svg_icons/camera.svg')),
                                        ),
                                      ),
                                      Positioned(
                                        top: 10,
                                        left: 10,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                          decoration: ShapeDecoration(
                                            color: const Color(0xFFACF7B6),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
                                          ),
                                          child: Text(
                                            'Actual image',
                                            style: AppTextStyles.bodysubtitleText.copyWith(
                                              color: const Color(0xFF004700),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(height: 2.height),

                                GestureDetector(
                                  onTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      builder: (_) {
                                        return SizedBox(
                                          height: 40.height,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(16.0),
                                                child: Text("Remarks", style: AppTextStyles.bodyTitleText),
                                              ),
                                              Expanded(
                                                child: ListView(
                                                  children: _remarksList.map((remark) {
                                                    return InkWell(
                                                      onTap: () {
                                                        setState(() {
                                                          _selectedRemarks[category.id] = remark;
                                                        });
                                                        Navigator.pop(context);
                                                      },
                                                      child: Column(
                                                        children: [
                                                          Container(
                                                            padding: const EdgeInsets.symmetric(vertical: 12),
                                                            alignment: Alignment.center,
                                                            child: Text(remark),
                                                          ),
                                                          const Divider(
                                                            color: Color(0xFFB4CCF4),
                                                            thickness: 1,
                                                            height: 1,
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(width: 1, color: Color(0xFFDADADA)),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          _selectedRemarks[category.id] ?? 'Remarks (optional)',
                                          style: AppTextStyles.secondaryText.copyWith(color: const Color(0xFF626265)),
                                        ),
                                        const Spacer(),
                                        const Icon(Icons.keyboard_arrow_down, color: Color(0xFF626265)),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 30),
        child: CustomButtonStyles.fullButton(
          onPressed: () {
            bool hasPhoto = _actualImages.values.any((file) => file != null);
            if (hasPhoto) {
              Navigator.pop(context, true);
            } else {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Please upload at least one photo')));
            }
          },
          text: 'Continue',
        ),
      ),
    );
  }
}
