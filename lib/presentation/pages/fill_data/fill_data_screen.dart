import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import '../../../app/enums/gender.dart';
import '../../../generated/l10n.dart';
import '../../widget/custom_green_button.dart';
import '../../widget/custom_text_field.dart';
import '../../widget/gender_selection.dart';
import '../../widget/section_title.dart';
import '../../widget/birthdate_field.dart';
import '../../widget/suggestion_field.dart';

class FieldDataScreen extends StatelessWidget {
  FieldDataScreen({super.key});

  final _firstNameController = TextEditingController();
  final _middleNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _motherNameController = TextEditingController();
  final _nationalNumberController = TextEditingController();
  final _birthdateController = TextEditingController();

  final ValueNotifier<Gender?> _selectedGender = ValueNotifier(null);
  final ValueNotifier<String?> _genderError = ValueNotifier(null);
  final ValueNotifier<String?> _birthdateError = ValueNotifier(null);

  void _submit() {
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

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
                  final percent = ((constraints.maxHeight - kToolbarHeight) / (158.h - kToolbarHeight)).clamp(0.0, 1.0);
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
                    SuggestionField(
                      controller: _firstNameController,
                      hintText: appLocalizations.enterFirstName,
                      fetchSuggestions: (query) async {
                        await Future.delayed(Duration(seconds: 3)); // 👈 لإجبار اللودينغ يظهر
                          throw Exception();
                          return ["mmm",query];
                      },
                    ),
                    SizedBox(height: 28.h),
                    SectionTitle(text: appLocalizations.middleName),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: _middleNameController,
                      hintText: appLocalizations.enterMiddleName,
                    ),
                    SizedBox(height: 28.h),
                    SectionTitle(text: appLocalizations.lastName),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: _lastNameController,
                      hintText: appLocalizations.enterLastName,
                      validator: (v) => v?.isEmpty == true ? appLocalizations.requiredField : null,
                    ),
                    SizedBox(height: 28.h),
                    SectionTitle(text: appLocalizations.mothersName),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: _motherNameController,
                      hintText: appLocalizations.enterMothersName,
                    ),
                    SizedBox(height: 28.h),
                    SectionTitle(text: appLocalizations.birthdate),
                    SizedBox(height: 10.h),
                    ValueListenableBuilder<String?>(
                      valueListenable: _birthdateError,
                      builder: (_, error, __) {
                        return BirthdateField(
                          hintText: appLocalizations.selectBirthdate,
                          controller: _birthdateController,
                          errorText: error,
                        );
                      },
                    ),
                    SizedBox(height: 28.h),
                    SectionTitle(text: appLocalizations.nationalNumber),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: _nationalNumberController,
                      keyboardType: TextInputType.number,
                      hintText: appLocalizations.enterNationalNumber,
                    ),
                    SizedBox(height: 28.h),
                    SectionTitle(text: appLocalizations.gender),
                    SizedBox(height: 10.h),
                    ValueListenableBuilder<Gender?>(
                      valueListenable: _selectedGender,
                      builder: (_, gender, __) {
                        return ValueListenableBuilder<String?>(
                          valueListenable: _genderError,
                          builder: (_, error, __) {
                            return GenderSelection(
                              selected: gender,
                              onChanged: (g) => _selectedGender.value = g,
                              errorText: error,
                            );
                          },
                        );
                      },
                    ),
                    SizedBox(height: 20.h),
                    CustomGreenButton(
                      onTap: _submit,
                      isLoading: false,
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
  }
}
