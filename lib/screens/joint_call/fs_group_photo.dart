// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/custom_buttons.dart';
import '../../utils/image_picker_utils.dart';

class FsGroupPhoto extends StatefulWidget {
  const FsGroupPhoto({super.key});

  @override
  State<FsGroupPhoto> createState() => _FsGroupPhotoState();
}

class _FsGroupPhotoState extends State<FsGroupPhoto> {
  File? _selectedImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Group Photo'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Take a group photo of your and your CM', style: AppTextStyles.title),
            SizedBox(height: 2.height),
            GestureDetector(
              onTap: () async {
                final img = await ImagePickerUtils.showImageSourceBottomSheet(context);
                if (img != null) {
                  setState(() => _selectedImage = img);
                }
              },
              child: Container(
                height: 45.height,
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                child: Center(
                  child: _selectedImage == null
                      ? SvgPicture.asset('assets/svg_icons/Image.svg', color: DynamicColors.primaryColor)
                      : Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            image: DecorationImage(image: FileImage(_selectedImage!), fit: BoxFit.cover),
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(text: 'Submit', onPressed: () {}),
      ),
    );
  }
}
