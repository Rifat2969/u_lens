import 'package:flutter/material.dart';

import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../../theme/custom_buttons.dart' show CustomButtonStyles;
import '../../../theme/text_field_styles.dart' show TextFieldStyles;
import '../../../theme/text_styles.dart' show AppTextStyles;
import '../../theme/colors.dart';
import 'language_selection_screen.dart' show LanguageSelectionScreen;

class RegisterScreen extends StatefulWidget {
  final String email;

  const RegisterScreen({super.key, required this.email});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _obscurePassword = true;
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: ''),
      backgroundColor: DynamicColors.backgroundColor,
      body: Container(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text("Register", style: AppTextStyles.title, textAlign: TextAlign.center),

              const SizedBox(height: 30),

              // Read-only Email Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black, width: 2),
                ),
                child: Text(
                  widget.email,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black54),
                ),
              ),

              const SizedBox(height: 25),

              // Password Field with Eye Toggle
              TextFormField(
                controller: _passwordController,
                cursorColor: Colors.black,
                obscureText: _obscurePassword,
                decoration: TextFieldStyles.passwordField(labelText: "Password").copyWith(
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      color: Colors.black,
                      size: 22,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password is required';
                  }
                  return null;
                },
              ),
              Spacer(),
              CustomButtonStyles.fullButton(
                text: "Continue", // button label
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LanguageSelectionScreen()));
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
