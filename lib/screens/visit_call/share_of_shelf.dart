// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/visit_call_models/sos_category_model.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../models/visit_call_models/store_details_model.dart';
import '../../../theme/colors.dart';
import '../../../theme/custom_appBar.dart';
import '../../../theme/custom_buttons.dart';
import '../../../theme/custom_radio.dart';
import '../../../utils/image_picker_utils.dart';
import '../../models/remarks/sos_remarks_model.dart';
import '../../models/shelving_norm_model.dart';
import '../../theme/custom_padding.dart';

class ShareOfShelf extends StatefulWidget {
  final StoreDetailsModel store;
  const ShareOfShelf({super.key, required this.store});

  @override
  State<ShareOfShelf> createState() => _ShareOfShelfState();
}

class _ShareOfShelfState extends State<ShareOfShelf> {
  bool _showTopInfoBar = true;
  String? _selectedRemark;

  late final List<SosCategoryModel> _categories = SosCategoryModel.dummyCategories();

  // Store all image pickers for each category
  List<List<File?>> _categoryPhotos = [];
  List<List<String?>> _boxSubCategoryNames = [];
  List<int> _boxCategoryIndices = [];

  // Track selected items for add more photos
  final Map<String, bool> _selectedItems = {};

  @override
  void initState() {
    super.initState();
    // Initialize with all subcategories from all categories
    _initializeBoxes();
  }

  void _initializeBoxes() {
    // Clear existing data
    _categoryPhotos = [];
    _boxSubCategoryNames = [];
    _boxCategoryIndices = [];

    // Calculate total number of subcategories across all categories
    for (int catIndex = 0; catIndex < _categories.length; catIndex++) {
      final category = _categories[catIndex];

      // Create a list for each category's photos
      final List<File?> categoryPhotoList = [];
      final List<String?> categoryNameList = [];

      // Add each subcategory as an initial box
      for (int subIndex = 0; subIndex < category.subCategories.length; subIndex++) {
        categoryPhotoList.add(null);
        categoryNameList.add(category.subCategories[subIndex]);
        _boxCategoryIndices.add(catIndex);
      }

      _categoryPhotos.add(categoryPhotoList);
      _boxSubCategoryNames.add(categoryNameList);
    }
  }

  Future<void> _showPhotoPreview(File image, bool isOutside) async {
    await showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          children: [
            Container(
              color: Colors.black, // Black background
              width: double.infinity,
              height: double.infinity,
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(image, fit: BoxFit.contain),
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: SvgPicture.asset('assets/svg_icons/cross.svg'),
              ),
            ),
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Red Retake Button
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                    child: IconButton(
                      onPressed: () async {
                        Navigator.pop(context); // Close preview first
                        for (int catIndex = 0; catIndex < _categoryPhotos.length; catIndex++) {
                          for (int imgIndex = 0; imgIndex < _categoryPhotos[catIndex].length; imgIndex++) {
                            if (_categoryPhotos[catIndex][imgIndex] == image) {
                              await _pickCategoryImage(catIndex, imgIndex);
                              return;
                            }
                          }
                        }
                      },
                      icon: const Icon(Icons.refresh, color: Colors.red, size: 28),
                    ),
                  ),
                  SizedBox(width: 32),
                  // Green Tick Button
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.check, color: Colors.green, size: 28),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickCategoryImage(int catIndex, int imgIndex) async {
    final File? image = await ImagePickerUtils.showImageSourceBottomSheet(context);
    if (image != null) {
      setState(() {
        _categoryPhotos[catIndex][imgIndex] = image;
      });
    }
  }

  void _addMorePhotos() {
    _selectedItems.clear();

    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateSB) {
            return Container(
              height: 70.height,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 3.height),
                  Text(
                    'Select Category',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: DynamicColors.primaryColor),
                  ),
                  SizedBox(height: 2.height),

                  Expanded(
                    child: ListView.builder(
                      itemCount: _categories.length,
                      itemBuilder: (context, categoryIndex) {
                        final category = _categories[categoryIndex];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              category.name,
                              style: TextStyle(
                                color: const Color(0xFF1C1C1E),
                                fontSize: 16,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                                height: 1,
                              ),
                            ),
                            SizedBox(height: 8),
                            ...category.subCategories.asMap().entries.map((subEntry) {
                              final subIndex = subEntry.key;
                              final subName = subEntry.value;
                              final itemKey = '$categoryIndex-$subIndex';
                              final isSelected = _selectedItems[itemKey] ?? false;

                              return Row(
                                children: [
                                  Checkbox(
                                    value: isSelected,
                                    onChanged: (value) {
                                      setStateSB(() {
                                        _selectedItems.clear();
                                        if (value == true) {
                                          _selectedItems[itemKey] = true;
                                        }
                                      });
                                    },
                                    side: BorderSide(color: DynamicColors.primaryColor, width: 2),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                    activeColor: DynamicColors.primaryColor,
                                    fillColor: MaterialStateProperty.resolveWith<Color?>((states) {
                                      if (states.contains(MaterialState.selected)) {
                                        return DynamicColors.primaryColor;
                                      }
                                      return Colors.transparent;
                                    }),
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  // Make the text tappable
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setStateSB(() {
                                          _selectedItems.clear();
                                          _selectedItems[itemKey] = true;
                                        });
                                      },
                                      child: Text(
                                        subName,
                                        style: TextStyle(
                                          color: const Color(0xFF48484A),
                                          fontSize: 14,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),
                            SizedBox(height: 16),
                          ],
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 2.height),

                  // Buttons
                  Row(
                    children: [
                      Expanded(
                        child: CustomButtonStyles.whiteHalfButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          text: 'Cancel',
                          borderColor: const Color(0xFFEAF2FF),
                        ),
                      ),
                      SizedBox(width: 2.width),
                      Expanded(
                        child: CustomButtonStyles.blueHalfButton(
                          onPressed: () {
                            // Find the selected item
                            String? selectedKey;
                            for (var entry in _selectedItems.entries) {
                              if (entry.value == true) {
                                selectedKey = entry.key;
                                break;
                              }
                            }

                            if (selectedKey != null) {
                              final keyParts = selectedKey.split('-');
                              if (keyParts.length == 2) {
                                final catIndex = int.tryParse(keyParts[0]);
                                final subIndex = int.tryParse(keyParts[1]);

                                if (catIndex != null && subIndex != null && catIndex < _categories.length) {
                                  final category = _categories[catIndex];
                                  if (subIndex < category.subCategories.length) {
                                    final subCategoryName = category.subCategories[subIndex];

                                    // Add new image picker box to the selected category
                                    setState(() {
                                      _categoryPhotos[catIndex].add(null);
                                      _boxSubCategoryNames[catIndex].add(subCategoryName);
                                    });

                                    Navigator.pop(context);
                                    return;
                                  }
                                }
                              }
                            }

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please select at least one subcategory'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                          text: 'Add',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _handleContinue() {
    // Flatten all photos to check if at least one is selected
    final allPhotos = _categoryPhotos.expand((list) => list).toList();

    if (allPhotos.every((photo) => photo == null)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Select at least one photo')));
      return;
    }

    Navigator.pop(context, true);
  }

  Widget _imagePickerBox({required File? file, required VoidCallback onTap, required String subCategoryName}) {
    return GestureDetector(
      onTap: () {
        if (file != null) {
          _showPhotoPreview(file, false); // Active preview for existing image
        } else {
          onTap(); // Pick image if empty
        }
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        width: 12.height,
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: file == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/svg_icons/camera.svg', height: 20),
                  SizedBox(height: 1.height),
                  Text(
                    subCategoryName,
                    style: TextStyle(
                      color: const Color(0xFF687487),
                      fontSize: 14,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.file(file, fit: BoxFit.cover),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 7,
                      child: Center(
                        child: Text(
                          subCategoryName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _tableHeaderCell(String text) {
    return SizedBox(
      height: 48,
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1C1C1E)),
        ),
      ),
    );
  }

  Widget _tableBodyCell(String text) {
    return SizedBox(
      height: 48,
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: Color(0xFF48484A)),
        ),
      ),
    );
  }

  void _showShelvingNormSheet() {
    final shelvingNormList = ShelvingNormModel.dummyList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return FractionallySizedBox(
          heightFactor: 0.8,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: ShapeDecoration(
                      color: Color(0xFFDEDEDE),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Shelving Norm',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1C1C1E)),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                // Use Flexible for the table container to make it scrollable without overlapping the bottom container
                Flexible(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFB4CCF4), width: 1.2),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Table(
                          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                          border: const TableBorder(
                            horizontalInside: BorderSide(color: Color(0xFFB4CCF4), width: 1),
                            verticalInside: BorderSide(color: Color(0xFFB4CCF4), width: 1),
                          ),
                          columnWidths: const {0: FlexColumnWidth(2), 1: FlexColumnWidth(2), 2: FlexColumnWidth(2)},
                          children: [
                            TableRow(
                              children: [
                                _tableHeaderCell('Category'),
                                _tableHeaderCell('Brand'),
                                _tableHeaderCell('Min Required Quantity'),
                              ],
                            ),
                            ...shelvingNormList.map(
                              (item) => TableRow(
                                children: [
                                  _tableBodyCell(item.category),
                                  _tableBodyCell(item.brand),
                                  _tableBodyCell(item.minReqQty.toString()),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5.height),
                CustomButtonStyles.fullButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  text: 'Understood',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Share of Shelf",
        actionIcon: Row(
          children: [
            IconButton(
              onPressed: _showShelvingNormSheet,
              icon: SvgPicture.asset('assets/svg_icons/exclamatory.svg', color: Colors.white, height: 24),
            ),
            SizedBox(width: 20),
          ],
        ),
      ),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_categoryPhotos.expand((list) => list).any((photo) => photo != null) && _showTopInfoBar)
                Container(
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.symmetric(horizontal: 10),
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
                      Expanded(
                        child: Text(
                          'You can Re-upload your images by tapping on them ',
                          style: TextStyle(
                            color: const Color(0xFF464892),
                            fontSize: 12,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _showTopInfoBar = false;
                          });
                        },
                        child: Icon(Icons.cancel_outlined, size: 20, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              SizedBox(height: 1.height),
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: _categories.length,
                itemBuilder: (context, catIndex) {
                  final category = _categories[catIndex];
                  final categoryPhotos = _categoryPhotos[catIndex];
                  final categoryNames = _boxSubCategoryNames[catIndex];

                  if (categoryPhotos.isEmpty && categoryNames.isEmpty) {
                    return const SizedBox(); // Skip empty categories
                  }

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(category.name, style: AppTextStyles.bodyTitleText),
                        const SizedBox(height: 12),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: categoryPhotos.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 2, // ← Change this from 1 to 0.8 or lower for shorter containers
                          ),
                          itemBuilder: (context, imgIndex) {
                            // Make sure we don't go out of bounds
                            final int subCategoryIndex = imgIndex >= categoryNames.length
                                ? categoryNames.length - 1
                                : imgIndex;

                            return _imagePickerBox(
                              file: categoryPhotos[imgIndex],
                              onTap: () => _pickCategoryImage(catIndex, imgIndex),
                              subCategoryName: categoryNames[subCategoryIndex] ?? '',
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 2.height),

              Text('Remark (optional)', style: AppTextStyles.bodyTitleText),
              SizedBox(height: 12),

              Column(
                children: allSosRemarks.map((remarkModel) {
                  final isSelected = _selectedRemark == remarkModel.remarks;
                  return CustomRadio(
                    selected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedRemark = remarkModel.remarks;
                      });
                    },
                    label: remarkModel.remarks,
                    labelStyle: AppTextStyles.secondaryText.copyWith(
                      color: isSelected ? DynamicColors.primaryColor : Colors.black,
                    ),
                  );
                }).toList(),
              ),

              SizedBox(height: 1.5.height),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 30),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: _addMorePhotos,
                child: Container(
                  height: 5.height,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFACF7B6),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  width: 42.width,
                  child: Text(
                    'Add Mode',
                    style: TextStyle(
                      color: const Color(0xFF347C37),
                      fontSize: 14,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                      height: 1.71,
                      letterSpacing: 0.14,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 2.width),
            Expanded(
              child: Opacity(
                opacity: _categoryPhotos.expand((e) => e).any((photo) => photo != null) ? 1 : 0.5,
                child: IgnorePointer(
                  ignoring: !_categoryPhotos.expand((e) => e).any((photo) => photo != null),
                  child: CustomButtonStyles.blueHalfButton(onPressed: _handleContinue, text: 'Continue'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
