import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';

import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../../theme/text_field_styles.dart' show TextFieldStyles;
import '../../theme/colors.dart';
import '../../theme/custom_padding.dart';
import 'login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Reset Password'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.height),
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: TextFieldStyles.passwordField(labelText: "New Password").copyWith(
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      color: Color(0xFF1F36C7),
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Password is required';
                  return null;
                },
              ),
              SizedBox(height: 3.height),

              TextFormField(
                controller: _confirmPasswordController,
                obscureText: _obscureConfirm,
                decoration: TextFieldStyles.passwordField(labelText: "Confirm Password").copyWith(
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirm ? Icons.visibility_off : Icons.visibility,
                      color: Color(0xFF1F36C7),
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureConfirm = !_obscureConfirm;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Confirm password is required';
                  if (value != _passwordController.text) return 'Passwords do not match';
                  return null;
                },
              ),

              SizedBox(height: 30),

              Spacer(),
              CustomButtonStyles.fullButton(
                text: "Done",
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                      (route) => false,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
