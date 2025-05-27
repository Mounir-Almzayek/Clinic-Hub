import 'package:flutter/material.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/pages/login/otp_screen.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';
import 'package:project1/presentation/widget/custom_text_field.dart';
import 'package:project1/presentation/widget/onboarding_widget/square_button.dart';

class LoginSwitcher extends StatefulWidget {
  const LoginSwitcher({super.key});

  @override
  _LoginSwitcherState createState() => _LoginSwitcherState();
}

class _LoginSwitcherState extends State<LoginSwitcher> {
  bool isDoctor = false;

  void toggleUserType() {
    setState(() {
      isDoctor = !isDoctor;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String userTypeText = isDoctor ? "Doctor" : "Patient";
    final Icon icon =
        isDoctor ? Icon(Icons.medical_services) : Icon(Icons.person);
    TextEditingController controller = TextEditingController();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: SquareButton(
                  icon: icon,
                  onPressed: toggleUserType,
                ),
              ),
              Center(
                child: Column(
                  children: [
                    SizedBox(height: 160),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                        children: [
                          TextSpan(
                            text:
                                'Enter your number or email to complete your login as a ',
                          ),
                          TextSpan(
                            text: userTypeText,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.mediumGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 50),
                    CustomTextField(
                      controller: controller,
                      hintText: 'Phone number',
                      keyboardType: TextInputType.numberWithOptions(),
                    ),
                    SizedBox(height: 50),
                    CustomGreenButton(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => OtpScreen()));
                      },
                      isLoading: false,
                      buttonText: 'Send code',
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
