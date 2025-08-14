import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import '../../../app/enums/gender.dart';
import '../../../business_logic/fill_data/fill_data_bloc.dart';
import '../../../business_logic/fill_data/fill_data_event.dart';
import '../../../business_logic/fill_data/fill_data_state.dart';
import '../../../generated/l10n.dart';
import '../../widget/custom_green_button.dart';
import '../../widget/custom_text_field.dart';
import '../../widget/gender_selection.dart';
import '../../widget/section_title.dart';
import '../../widget/birthdate_field.dart';

// ignore: must_be_immutable
class FieldDataScreen extends StatelessWidget {
  FieldDataScreen({super.key});

  final _firstNameController = TextEditingController();
  final _middleNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _motherNameController = TextEditingController();
  final _nationalNumberController = TextEditingController();
  final _birthdateController = TextEditingController();
  Gender _currentGender = Gender.male;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FillDataBloc, FillDataState>(
      listener: (context, state) {
        if (state is FillDataInitial) {
          if (_firstNameController.text.isEmpty) {
            _firstNameController.text = state.request.firstName;
          }
          if (_middleNameController.text.isEmpty) {
            _middleNameController.text = state.request.middleName;
          }
          if (_lastNameController.text.isEmpty) {
            _lastNameController.text = state.request.lastName;
          }
          if (_motherNameController.text.isEmpty) {
            _motherNameController.text = state.request.motherName;
          }
          if (_birthdateController.text.isEmpty) {
            _birthdateController.text = state.request.birthdate;
          }
          if (_nationalNumberController.text.isEmpty) {
            _nationalNumberController.text = state.request.nationalNumber;
          }
        } else if (state is FillDataSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
            ),
          );
          context.go(Routes.userHomePath);
        } else if (state is FillDataFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
          Future.delayed(const Duration(seconds: 3), () {
            context.read<FillDataBloc>().add(ResetState(
                  firstName: _firstNameController.text,
                  middleName: _middleNameController.text,
                  lastName: _lastNameController.text,
                  motherName: _motherNameController.text,
                  birthdate: _birthdateController.text,
                  nationalNumber: _nationalNumberController.text,
                  gender: Gender.male,
                ));
          });
        }
      },
      builder: (context, state) {
        final appLocalizations = S.of(context);

        String? validateFirstName(String? value) {
          if (value == null || value.isEmpty) {
            return appLocalizations.requiredField;
          }
          return null;
        }

        String? validateMiddleName(String? value) {
          if (value == null || value.isEmpty) {
            return appLocalizations.requiredField;
          }
          return null;
        }

        String? validateLastName(String? value) {
          if (value == null || value.isEmpty) {
            return appLocalizations.requiredField;
          }
          return null;
        }

        String? validateMotherName(String? value) {
          if (value == null || value.isEmpty) {
            return appLocalizations.requiredField;
          }
          return null;
        }

        String? validateBirthdate(String? value) {
          if (value == null || value.isEmpty) {
            return appLocalizations.requiredField;
          }
          return null;
        }

        String? validateNationalNumber(String? value) {
          if (value == null || value.isEmpty) {
            return appLocalizations.requiredField;
          }
          return null;
        }

        bool isFormValid() {
          return validateFirstName(_firstNameController.text) == null &&
              validateMiddleName(_middleNameController.text) == null &&
              validateLastName(_lastNameController.text) == null &&
              validateMotherName(_motherNameController.text) == null &&
              validateBirthdate(_birthdateController.text) == null &&
              validateNationalNumber(_nationalNumberController.text) == null;
        }

        void submit() {
          if (state is FillDataInitial) {
            final currentState = state;
            if (!isFormValid()) {
              return;
            }
            context
                .read<FillDataBloc>()
                .add(SendFillDataRequest(currentState.request));
          }
        }

        return Scaffold(
          body: NotificationListener<ScrollNotification>(
            onNotification: (_) => true,
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 158.h,
                  backgroundColor: AppColors.dark,
                  automaticallyImplyLeading: false,
                  flexibleSpace: LayoutBuilder(
                    builder: (context, constraints) {
                      final percent =
                          ((constraints.maxHeight - kToolbarHeight) /
                                  (158.h - kToolbarHeight))
                              .clamp(0.0, 1.0);
                      return FlexibleSpaceBar(
                        titlePadding: EdgeInsetsDirectional.only(
                          start: 20.w,
                          bottom: 16.h,
                        ),
                        title: AnimatedOpacity(
                          duration: const Duration(milliseconds: 200),
                          opacity: percent == 1.0 ? 1.0 : 0.0,
                          child: Text(
                            appLocalizations.appBarTitle,
                            style: AppTextStyles.language(context).copyWith(
                              color: AppColors.brightWhite,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(14.r),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10.h),
                        SectionTitle(text: appLocalizations.firstName),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          controller: _firstNameController,
                          hintText: appLocalizations.enterFirstName,
                          onChanged: (value) {
                            context
                                .read<FillDataBloc>()
                                .add(SetFirstName(value));
                          },
                          validator: validateFirstName,
                        ),
                        SizedBox(height: 28.h),
                        SectionTitle(text: appLocalizations.middleName),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          controller: _middleNameController,
                          hintText: appLocalizations.enterMiddleName,
                          onChanged: (value) {
                            context
                                .read<FillDataBloc>()
                                .add(SetMiddleName(value));
                          },
                          validator: validateMiddleName,
                        ),
                        SizedBox(height: 28.h),
                        SectionTitle(text: appLocalizations.lastName),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          controller: _lastNameController,
                          hintText: appLocalizations.enterLastName,
                          validator: validateLastName,
                          onChanged: (value) {
                            context
                                .read<FillDataBloc>()
                                .add(SetLastName(value));
                          },
                        ),
                        SizedBox(height: 28.h),
                        SectionTitle(text: appLocalizations.mothersName),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          controller: _motherNameController,
                          hintText: appLocalizations.enterMothersName,
                          validator: validateMotherName,
                          onChanged: (value) {
                            context
                                .read<FillDataBloc>()
                                .add(SetMotherName(value));
                          },
                        ),
                        SizedBox(height: 28.h),
                        SectionTitle(text: appLocalizations.birthdate),
                        SizedBox(height: 10.h),
                        BirthdateField(
                          hintText: appLocalizations.selectBirthdate,
                          controller: _birthdateController,
                          onChanged: (value) {
                            context
                                .read<FillDataBloc>()
                                .add(SetBirthdate(value));
                          },
                          validator: validateBirthdate,
                        ),
                        SizedBox(height: 28.h),
                        SectionTitle(text: appLocalizations.nationalNumber),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          controller: _nationalNumberController,
                          keyboardType: TextInputType.number,
                          hintText: appLocalizations.enterNationalNumber,
                          validator: validateNationalNumber,
                          onChanged: (value) {
                            context
                                .read<FillDataBloc>()
                                .add(SetNationalNumber(value));
                          },
                        ),
                        SizedBox(height: 28.h),
                        SectionTitle(text: appLocalizations.gender),
                        SizedBox(height: 10.h),
                        GenderSelection(
                          selected: _currentGender,
                          onChanged: (g) {
                            _currentGender = g;
                            context.read<FillDataBloc>().add(SetGender(g));
                          },
                        ),
                        SizedBox(height: 20.h),
                        CustomGreenButton(
                          onTap: submit,
                          isLoading: state is FillDataLoading,
                          disabled: !isFormValid(),
                          buttonText: appLocalizations.submitButton,
                        ),
                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
