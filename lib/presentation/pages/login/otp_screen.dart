import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/widget/onboarding_widget/square_button.dart';

class OtpScreen extends StatefulWidget {
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String otpCode = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: SquareButton(
                  icon: const Icon(Icons.arrow_back_ios_new, size: 24),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(height: 40),
              Text.rich(
                TextSpan(
                  text:
                      "A verification code has been sent to you successfully. ",
                  style: TextStyle(fontSize: 16, color: AppColors.mediumGray),
                  children: const [
                    TextSpan(
                      text: "Use it here.",
                      style: TextStyle(
                        color: AppColors.darkGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              PinCodeTextField(
                appContext: context,
                length: 4,
                onChanged: (value) => setState(() => otpCode = value),
                keyboardType: TextInputType.number,
                animationType: AnimationType.fade,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(12),
                  fieldHeight: 60,
                  fieldWidth: 60,
                  activeColor: AppColors.darkGreen,
                  selectedColor: AppColors.darkGray,
                  inactiveColor: Colors.grey.shade300,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // print("Entered OTP: $otpCode");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkGreen,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    "Check the code",
                    style:
                        TextStyle(fontSize: 16, color: AppColors.brightWhite),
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
