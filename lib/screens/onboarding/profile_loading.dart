import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/colors.dart';
import 'login_screen.dart' show LoginScreen;

class ProfileLoading extends StatelessWidget {
  const ProfileLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.backgroundColor,
      body: Container(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 28.height),
              SizedBox(
                width: 90, // adjust width of the circle
                height: 90, // adjust height/radius
                child: CircularProgressIndicator(
                  value: null,
                  strokeWidth: 8, // adjust thickness
                  color: Colors.black12,
                ),
              ),
              SizedBox(height: 5.height),
              Text("Setting up your profile", style: AppTextStyles.title),
              SizedBox(height: 2.height),
              Text("Downloading outlet info...", style: AppTextStyles.bodyText),
              SizedBox(height: 2.height),
              Text("Downloading material data...", style: AppTextStyles.bodyText),
              Spacer(),
              CustomButtonStyles.fullButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                },
                text: "Done",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
