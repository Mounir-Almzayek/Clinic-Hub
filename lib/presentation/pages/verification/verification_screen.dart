import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/enums/user_role.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/verification/verification_bloc.dart';
import 'package:project1/business_logic/verification/verification_event.dart';
import 'package:project1/business_logic/verification/verification_state.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/back_button_widget.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerificationScreen extends StatelessWidget {
  final String phoneNumber;
  final UserRole role;
  final TextEditingController _otpController = TextEditingController();

  VerificationScreen({
    super.key,
    required this.phoneNumber,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VerificationBloc, VerificationState>(
      listener: (context, state) {
        if (state is VerificationSuccess) {
          if (role == UserRole.doctor) {
            context.go(Routes.doctorHomePath);
          } else if (!state.response.filledData) {
            context.go(Routes.fillDataPath);
          } else {
            context.go(Routes.userHomePath);
          }
          Future.delayed(const Duration(seconds: 3), () {
            context.read<VerificationBloc>().add(ResetState(phoneNumber, role));
          });
        } else if (state is VerificationFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
          Future.delayed(const Duration(seconds: 3), () {
            context.read<VerificationBloc>().add(ResetState(phoneNumber, role));
          });
        }
      },
      builder: (context, state) {
        void checkCode() {
          if (state is VerificationInitial) {
            context.read<VerificationBloc>().add(SetPhoneNumber(phoneNumber));
            context.read<VerificationBloc>().add(SetRole(role));
            context
                .read<VerificationBloc>()
                .add(SendVerificationRequest(state.request));
          }
        }

        String? validateOTP(String? value) {
          if (value == null || value.isEmpty) {
            return S.of(context).phoneEmpty;
          }
          if (value.length != 4) {
            return S.of(context).phoneInvalid;
          }
          return null;
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 20.0.h),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomBackButton(),
                    SizedBox(height: 160.h),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: S.of(context).verificationCodeSent,
                            style: AppTextStyles.language(context).copyWith(
                              fontSize: 16.sp,
                              color: AppColors.mediumGray,
                            ),
                          ),
                          TextSpan(
                            text: S.of(context).useItHere,
                            style: AppTextStyles.language(context).copyWith(
                              fontSize: 16.sp,
                              color: AppColors.darkGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.start,
                    ),
                    SizedBox(height: 50.h),
                    PinCodeTextField(
                      appContext: context,
                      length: 4,
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      animationType: AnimationType.fade,
                      onChanged: (value) {
                        context.read<VerificationBloc>().add(SetOtpCode(value));
                      },
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(12.r),
                        fieldHeight: 55.h,
                        fieldWidth: 55.w,

                        activeColor: AppColors.darkGreen,
                        selectedColor: AppColors.darkGreen,
                        inactiveColor: const Color(0xFFC4C4DA),
                        activeFillColor: AppColors.brightWhite,
                        selectedFillColor: AppColors.brightWhite,
                        disabledColor: AppColors.brightWhite,
                        inactiveFillColor: AppColors.brightWhite,
                      ),
                    ),
                    SizedBox(height: 40.h),
                    CustomGreenButton(
                      onTap: checkCode,
                      disabled: validateOTP(_otpController.text) != null,
                      isLoading: state is VerificationLoading,
                      buttonText: S.of(context).checkCode,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
