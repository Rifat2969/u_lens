// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/visit_call_models/store_details_model.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../theme/colors.dart';
import '../../../theme/custom_buttons.dart';
import '../../../utils/image_picker_utils.dart' show ImagePickerUtils;
import '../../models/remarks/sos_remarks_model.dart';
import '../../theme/custom_padding.dart';
import '../../theme/custom_radio.dart';

class ShareOfSachetScreen extends StatefulWidget {
  final StoreDetailsModel store;
  const ShareOfSachetScreen({super.key, required this.store});

  @override
  State<ShareOfSachetScreen> createState() => _ShareOfSachetScreenState();
}

class _ShareOfSachetScreenState extends State<ShareOfSachetScreen> {
  List<File?> _gridPhotos = [];
  String? _selectedRemark;

  @override
  void initState() {
    super.initState();
    // Start with 2 photo boxes
    _gridPhotos = List<File?>.filled(2, null);
  }

  Future<void> _pickImage(int index) async {
    final File? image = await ImagePickerUtils.showImageSourceBottomSheet(context);
    if (image != null) {
      setState(() {
        _gridPhotos[index] = image;
      });
    }
  }

  Future<void> _showPhotoPreview(File image) async {
    await showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          children: [
            Container(
              color: Colors.black,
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
                  // Retake
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                    child: IconButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        final index = _gridPhotos.indexOf(image);
                        if (index != -1) {
                          await _pickImage(index);
                        }
                      },
                      icon: const Icon(Icons.refresh, color: Colors.red, size: 28),
                    ),
                  ),
                  const SizedBox(width: 32),
                  // Confirm
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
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

  void _addMorePhotos() {
    setState(() {
      _gridPhotos = List<File?>.from(_gridPhotos)..add(null);
    });
  }

  bool get hasAnyPhoto {
    return _gridPhotos.any((photo) => photo != null);
  }

  Widget _imagePickerBox({required File? file, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: () {
        if (file != null) {
          _showPhotoPreview(file);
        } else {
          onTap();
        }
      },
      child: Container(
        height: 20.height,
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: file == null
            ? Center(child: SvgPicture.asset("assets/svg_icons/camera.svg"))
            : ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.file(file, fit: BoxFit.cover, width: double.infinity, height: double.infinity),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;

    return Scaffold(
      appBar: const CustomAppBar(title: "Share Of Sachet"),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Upload photo title
              Text('Upload photo', style: AppTextStyles.bodyTitleText),
              SizedBox(height: 2.height),

              // Grid of photo boxes
              SizedBox(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1,
                  ),
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: _gridPhotos.length,
                  itemBuilder: (context, index) {
                    return _imagePickerBox(file: _gridPhotos[index], onTap: () => _pickImage(index));
                  },
                ),
              ),
              SizedBox(height: 2.height),

              Text('Remarks (optional)', style: AppTextStyles.bodyTitleText),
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
                opacity: hasAnyPhoto ? 1 : 0.5,
                child: IgnorePointer(
                  ignoring: !hasAnyPhoto,
                  child: CustomButtonStyles.blueHalfButton(
                    onPressed: () {
                      Navigator.pop(context, true);
                    },
                    text: 'Continue',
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
