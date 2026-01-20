import 'dart:io' show File;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/EndDay/report_success_screen.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_buttons.dart' show CustomButtonStyles;
import 'package:ubl/theme/text_styles.dart';
import 'package:ubl/utils/image_picker_utils.dart' show ImagePickerUtils;

import '../../theme/colors.dart';
import '../../theme/custom_padding.dart';

class DamagedItemsPhotoScreen extends StatefulWidget {
  const DamagedItemsPhotoScreen({super.key});

  @override
  State<DamagedItemsPhotoScreen> createState() => _DamagedItemsPhotoScreenState();
}

class _DamagedItemsPhotoScreenState extends State<DamagedItemsPhotoScreen> {
  final List<String?> _damagedImages = List<String?>.filled(4, null);

  Future<void> _pickImage(int index) async {
    final image = await ImagePickerUtils.showImageSourceBottomSheet(context);
    if (image != null) {
      setState(() {
        _damagedImages[index] = image.path;
      });
    }
  }

  bool get _hasAtLeastOneImage {
    return _damagedImages.any((image) => image != null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Damaged Items'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Take images of damaged materials', style: AppTextStyles.title),
            SizedBox(height: 20),

            GestureDetector(
              onTap: () => _pickImage(0),
              child: Container(
                width: double.infinity,
                height: 30.height,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: _damagedImages[0] != null ? Colors.black : Colors.white,
                ),
                child: _damagedImages[0] != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.file(
                          File(_damagedImages[0]!),
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      )
                    : Center(child: SvgPicture.asset('assets/svg_icons/camera.svg', height: 60)),
              ),
            ),

            const Spacer(),

            CustomButtonStyles.fullButton(
              text: "Next",
              onPressed: () {
                if (_hasAtLeastOneImage) {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ReportSuccessScreen()));
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
