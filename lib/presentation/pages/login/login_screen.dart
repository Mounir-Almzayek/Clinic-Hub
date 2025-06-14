import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/enums/user_role.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/business_logic/login/login_bloc.dart';
import 'package:project1/business_logic/login/login_event.dart';
import 'package:project1/business_logic/login/login_state.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';
import 'package:project1/presentation/widget/custom_text_field.dart';
import 'package:project1/presentation/widget/onboarding_widget/square_button.dart';
import '../../../app/styles/app_text_styles.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is LoginInitial) {
          _phoneController.text = state.request.phoneNumber;
        } else if (state is LoginSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
            ),
          );
          context.pushNamed(Routes.verify, extra: {
            'phoneNumber': state.phoneNumber,
            'role': state.role,
          });
          Future.delayed(const Duration(seconds: 3), () {
            context.read<LoginBloc>().add(ResetState(
                  _phoneController.text,
                  state.role,
                ));
          });
        } else if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
            ),
          );
          Future.delayed(const Duration(seconds: 3), () {
            context.read<LoginBloc>().add(ResetState(
                  _phoneController.text,
                  UserRole.patient,
                ));
          });
        }
      },
      builder: (context, state) {
        final isDoctor = state is LoginInitial
            ? state.request.role == UserRole.doctor
            : false;
        final String userTypeText =
            isDoctor ? S.of(context).doctor : S.of(context).patient;
        final Icon icon = isDoctor
            ? const Icon(Icons.medical_services_rounded)
            : const Icon(Icons.person_rounded);

        void toggleUserType() {
          context
              .read<LoginBloc>()
              .add(SetRole(isDoctor ? UserRole.patient : UserRole.doctor));
        }

        void sendCode() {
          if (state is LoginInitial) {
            context.read<LoginBloc>().add(SendLoginRequest(state.request));
          }
        }

        String? validatePhone(String? value) {
          if (value == null || value.isEmpty) {
            return S.of(context).phoneEmpty;
          }
          if (value.length != 10 || !value.startsWith('09')) {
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
                          SizedBox(height: 160.h),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: S.of(context).loginAs(''),
                                  style:
                                      AppTextStyles.language(context).copyWith(
                                    fontSize: 16.sp,
                                    color: AppColors.mediumGray,
                                  ),
                                ),
                                TextSpan(
                                  text: userTypeText,
                                  style:
                                      AppTextStyles.language(context).copyWith(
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
                          CustomTextField(
                            controller: _phoneController,
                            hintText: S.of(context).phoneNumber,
                            keyboardType:
                                const TextInputType.numberWithOptions(),
                            validator: validatePhone,
                            onChanged: (value) {
                              context
                                  .read<LoginBloc>()
                                  .add(SetPhoneNumber(value));
                            },
                          ),
                          SizedBox(height: 40.h),
                          CustomGreenButton(
                            onTap: sendCode,
                            disabled:
                                validatePhone(_phoneController.text) != null,
                            isLoading: state is LoginLoading,
                            buttonText: S.of(context).sendCode,
                          ),
                        ],
                      ),
                    )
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
