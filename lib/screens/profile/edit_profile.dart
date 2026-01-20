import 'dart:io';

import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart' show AppTextStyles;
import 'package:ubl/utils/image_picker_utils.dart' show ImagePickerUtils;

import '../../auth/auth_service.dart';
import '../../models/user/user_model.dart';
import '../../theme/custom_padding.dart';

class EditProfile extends StatefulWidget {
  final String name;
  const EditProfile({super.key, required this.name});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  File? _selectedImage;

  final isFS = AuthService.isFS;
  late UserModel user = isFS
      ? (fsEmployees.isNotEmpty ? fsEmployees.first : cmEmployees.first)
      : (cmEmployees.isNotEmpty ? cmEmployees.first : fsEmployees.first);

  Future<void> _pickImage() async {
    final File? image = await ImagePickerUtils.showImageSourceBottomSheet(context);
    if (image != null) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'My Profile'),
      backgroundColor: DynamicColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: DynamicPadding.bodyPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: DynamicColors.primaryColor, width: 2),
                        color: Colors.transparent,
                      ),
                      child: ClipOval(
                        child: _selectedImage != null
                            ? Image.file(_selectedImage!, fit: BoxFit.cover)
                            : Image.asset(
                                'assets/images/user.jpg',
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: ShapeDecoration(color: const Color(0xFFB4CCF4), shape: OvalBorder()),
                          child: const Icon(Icons.camera_alt_outlined, color: DynamicColors.primaryColor, size: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 1.height),
              Text(user.name, style: AppTextStyles.title.copyWith(color: DynamicColors.primaryColor)),
              SizedBox(height: 5),
              Text(
                '${isFS ? 'Field Supervisor' : 'Customer Merchandiser'}',
                style: AppTextStyles.secondaryText.copyWith(color: Color(0xFF48484A)),
              ),
              Text(
                'Joined ${user.joinDate}',
                style: TextStyle(
                  color: const Color(0xFF48484A),
                  fontSize: 12,
                  fontFamily: 'Fustat',
                  fontWeight: FontWeight.w400,
                  height: 2.33,
                ),
              ),
              SizedBox(height: 3.height),
              Container(
                padding: EdgeInsets.all(20),
                width: 100.width,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text('Employee ID', style: AppTextStyles.secondaryText),
                        Spacer(),
                        Text(user.employeeId, style: AppTextStyles.secondaryText),
                      ],
                    ),
                    SizedBox(height: 1.5.height),
                    Row(
                      children: [
                        Text('Email', style: AppTextStyles.secondaryText),
                        Spacer(),
                        Text(user.email, style: AppTextStyles.secondaryText),
                      ],
                    ),
                    SizedBox(height: 1.5.height),
                    Row(
                      children: [
                        Text('Phone', style: AppTextStyles.secondaryText),
                        Spacer(),
                        Text(user.phoneNumber, style: AppTextStyles.secondaryText),
                      ],
                    ),
                    SizedBox(height: 1.5.height),
                    Row(
                      children: [
                        Text('Region', style: AppTextStyles.secondaryText),
                        Spacer(),
                        Text(user.region, style: AppTextStyles.secondaryText),
                      ],
                    ),
                    SizedBox(height: 1.5.height),
                    Row(
                      children: [
                        Text('Town', style: AppTextStyles.secondaryText),
                        Spacer(),
                        Text(user.territory, style: AppTextStyles.secondaryText),
                      ],
                    ),
                    SizedBox(height: 1.5.height),
                  ],
                ),
              ),
              SizedBox(height: 2.height),
              InkWell(
                onTap: () {},
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  width: 100.width,
                  height: 6.height,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      Text("Sign out", style: AppTextStyles.secondaryText.copyWith(color: Color(0xFFBE2D28))),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios, color: Color(0xFF9575CD)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
