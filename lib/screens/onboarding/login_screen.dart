// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../provider/login_provider.dart';
import '../../../theme/colors.dart';
import '../../../theme/custom_appBar.dart';
import '../../../theme/custom_buttons.dart';
import '../../extention/number_exe.dart';
import '../../theme/custom_padding.dart';
import '../../utils/size_config.dart';
import 'OTP_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late LoginProvider provider;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.phoneController.addListener(provider.formatPhoneNumber);
    });
  }

  @override
  void didChangeDependencies() {
    provider = context.read<LoginProvider>();
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.initMediaQuery(context);

    return Scaffold(
      appBar: const CustomAppBar(title: 'Login', showBackButton: false),
      backgroundColor: DynamicColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: DynamicPadding.bodyPadding,
          child: Consumer<LoginProvider>(
            builder: (_, state, __) {
              return Form(
                key: state.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 11.height),
                    Center(child: SvgPicture.asset('assets/svg_icons/Illustration.svg')),
                    SizedBox(height: 15.height),

                    TextFormField(
                      controller: state.phoneController,
                      decoration: _inputDecoration(),
                      keyboardType: TextInputType.phone,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(12)],
                      validator: state.validatePhoneNumber,
                    ),

                    SizedBox(height: 20.height),

                    if (state.errorMessage != null)
                      Text(state.errorMessage!, style: const TextStyle(color: Colors.red)),
                  ],
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 30),
        child: Consumer<LoginProvider>(
          builder: (_, state, __) {
            return CustomButtonStyles.fullButton(
              text: state.isLoading ? 'Loading...' : 'Continue',
              onPressed: () {
                if (state.isLoading) return;

                state.login().then((success) {
                  if (!success) return;

                  if (context.mounted) {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OTPScreen()));
                  }
                });
              },
            );
          },
        ),
      ),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      labelText: "Phone Number",
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
    );
  }
}
