// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/visit_call_models/store_details_model.dart';
import 'package:ubl/theme/custom_appBar.dart';

import '../../../models/visit_call_models/POSM_category_model.dart' show allPOSMCategoriesWithItems;
import '../../../theme/colors.dart';
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../../utils/image_picker_utils.dart' show ImagePickerUtils;
import '../../theme/custom_padding.dart';

class ShareOfPOSMScreen extends StatefulWidget {
  final StoreDetailsModel store;

  const ShareOfPOSMScreen({super.key, required this.store});

  @override
  State<ShareOfPOSMScreen> createState() => _ShareOfPOSMScreenState();
}

class _ShareOfPOSMScreenState extends State<ShareOfPOSMScreen> {
  List<File?> _gridPhotos = [];
  // Store item names for each photo box
  List<String?> _boxItemNames = [];

  // Track selected items for add more photos (checkboxes)
  final Map<String, bool> _selectedItems = {};

  @override
  void initState() {
    super.initState();
    // Initialize with total number of items across all categories
    _initializeBoxes();
  }

  void _initializeBoxes() {
    int totalItems = 0;
    for (var category in allPOSMCategoriesWithItems) {
      totalItems += category.items.length;
    }

    // Create growable lists instead of fixed-length lists
    _gridPhotos = List<File?>.generate(totalItems, (index) => null); // This creates a growable list
    _boxItemNames = List<String?>.generate(totalItems, (index) => null); // This creates a growable list

    // Assign item names to each box
    int boxIndex = 0;
    for (var category in allPOSMCategoriesWithItems) {
      for (var item in category.items) {
        _boxItemNames[boxIndex] = item.itemName;
        boxIndex++;
      }
    }
  }

  // Move _showPhotoPreview here so it is accessible to the GestureDetector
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
                      Navigator.pop(context); // close preview
                      final index = _gridPhotos.indexOf(image);
                      if (index >= 0) {
                        final File? newImage = await ImagePickerUtils.showImageSourceBottomSheet(context);
                        if (newImage != null) {
                          setState(() {
                            _gridPhotos[index] = newImage;
                          });
                        }
                      }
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

  Future<void> _pickImage(int index) async {
    final File? image = await ImagePickerUtils.showImageSourceBottomSheet(context);
    if (image != null) {
      setState(() {
        _gridPhotos[index] = image;
      });
    }
  }

  void _addMorePhotos() {
    _selectedItems.clear();

    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateSB) {
            return Container(
              height: 50.height,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 5.height,
                      height: 4,
                      decoration: ShapeDecoration(
                        color: const Color(0xFFDEDEDE),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                  ),
                  SizedBox(height: 3.height),
                  Text(
                    'Add More New Box',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: DynamicColors.primaryColor),
                  ),
                  SizedBox(height: 2.height),

                  Expanded(
                    child: ListView.builder(
                      itemCount: allPOSMCategoriesWithItems.length,
                      itemBuilder: (context, categoryIndex) {
                        final category = allPOSMCategoriesWithItems[categoryIndex];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...category.items.asMap().entries.map((itemEntry) {
                              final itemIndex = itemEntry.key;
                              final item = itemEntry.value;
                              final itemKey = '$categoryIndex-$itemIndex';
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
                                  Expanded(
                                    child: Text(
                                      item.itemName,
                                      style: const TextStyle(fontSize: 14, color: Colors.black),
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ],
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 2.height),

                  // Buttons
                  Padding(
                    padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 30),
                    child: Row(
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
                                  final itemIndex = int.tryParse(keyParts[1]);
                                  if (catIndex != null &&
                                      itemIndex != null &&
                                      catIndex < allPOSMCategoriesWithItems.length) {
                                    final category = allPOSMCategoriesWithItems[catIndex];
                                    if (itemIndex < category.items.length) {
                                      final itemName = category.items[itemIndex].itemName;

                                      // Add ONE new photo box (preserving existing ones)
                                      setState(() {
                                        _gridPhotos.add(null); // Add new empty slot
                                        _boxItemNames.add(itemName); // Add item name
                                      });

                                      Navigator.pop(context);
                                      return;
                                    }
                                  }
                                }
                              }

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Please select at least one item'), backgroundColor: Colors.red),
                              );
                            },
                            text: 'Add',
                          ),
                        ),
                      ],
                    ),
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

  @override
  Widget build(BuildContext context) {
    final store = widget.store;

    return Scaffold(
      appBar: const CustomAppBar(title: "Share Of POSM"),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 2.height),
              SizedBox(
                height: (_gridPhotos.length <= 4 ? 43.height : (_gridPhotos.length / 2).ceil() * (25.height)),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.9,
                  ),
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: _gridPhotos.length,
                  itemBuilder: (context, index) {
                    bool isActive = _gridPhotos[index] != null;
                    String? itemName = _boxItemNames[index];

                    return GestureDetector(
                      onTap: () {
                        if (_gridPhotos[index] != null) {
                          _showPhotoPreview(_gridPhotos[index]!, true);
                        } else {
                          _pickImage(index);
                        }
                      },
                      child: Container(
                        height: 20.height,
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: Stack(
                          children: [
                            // Image fills the entire container
                            if (isActive)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.file(
                                  _gridPhotos[index]!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              ),

                            // Camera icon and item name when no image
                            if (!isActive)
                              Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset("assets/svg_icons/camera.svg"),
                                    SizedBox(height: 1.height),
                                    if (itemName != null)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                        child: Text(
                                          itemName,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: const Color(0xFF687487),
                                            fontSize: 12,
                                            fontFamily: 'Fustat',
                                            fontWeight: FontWeight.w400,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 2.height),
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
                    'Add more',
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
                opacity: _gridPhotos.every((photo) => photo == null) ? 0.5 : 1.0,
                child: InkWell(
                  onTap: _gridPhotos.every((photo) => photo == null)
                      ? null
                      : () {
                          Navigator.pop(context);
                          Navigator.pop(context, true);
                        },
                  child: Container(
                    height: 5.height,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: DynamicColors.primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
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
            ),
          ],
        ),
      ),
    );
  }
}
