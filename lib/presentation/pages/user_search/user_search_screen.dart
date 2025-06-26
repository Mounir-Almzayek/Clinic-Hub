import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/presentation/widget/loader.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/styles/app_colors.dart';
import '../../../app/styles/app_text_styles.dart';
import '../../../business_logic/doctor/doctor_bloc.dart';
import '../../../business_logic/doctor/doctor_event.dart';
import '../../../business_logic/doctor/doctor_state.dart';
import '../../../business_logic/speciality/speciality_bloc.dart';
import '../../../business_logic/speciality/speciality_event.dart';
import '../../../business_logic/speciality/speciality_state.dart';
import '../../../generated/l10n.dart';
import '../../widget/custom_search_field.dart';
import '../../widget/doctor_info_widget.dart';
import '../../widget/section_title.dart';
import '../../widget/selectable_categories.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/data/models/doctors_response.dart';
import '../../widget/retry_widget.dart';

class UserSearchScreen extends StatelessWidget {
  const UserSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: SvgPicture.asset(
              'assets/curved background.svg',
              width: 360.w,
              height: 329.w,
            ),
          ),
          Positioned(
            top: 85.h,
            child: SizedBox(
              width: 290.w,
              child: Padding(
                padding: EdgeInsets.only(
                  right: Localizations.localeOf(context).languageCode == 'ar'
                      ? 20.w
                      : 0,
                  left: Localizations.localeOf(context).languageCode == 'en'
                      ? 20.w
                      : 0,
                ),
                child: Text(
                  appLocalizations.findTopDoctor,
                  style: AppTextStyles.language(context).copyWith(
                    color: AppColors.brightWhite,
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w800,
                  ),
                  textDirection:
                      Localizations.localeOf(context).languageCode == 'ar'
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                ),
              ),
            ),
          ),
          Positioned(
            top: 40.h,
            left: Localizations.localeOf(context).languageCode == 'ar'
                ? 20.w
                : null,
            right: Localizations.localeOf(context).languageCode == 'en'
                ? 20.w
                : null,
            child: GestureDetector(
              onTap: () {
                context.push(Routes.elevenLabsPath);
              },
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  'assets/comment_light.svg',
                  width: 24.w,
                  height: 24.w,
                ),
              ),
            ),
          ),
          Positioned(
            top: 203.h,
            left: 19.5.w,
            child: SizedBox(
              width: 322.w,
              height: 56.h,
              child: CustomSearchField(
                controller: TextEditingController(),
                onChanged: (query) {
                  context.read<DoctorBloc>().add(SearchDoctors(query));
                },
              ),
            ),
          ),
          Positioned(
            top: 341.h,
            child: Container(
              padding: EdgeInsets.only(
                left: 15.w,
                right: 15.w,
              ),
              width: 360.w,
              height: 455.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionTitle(
                    text: appLocalizations.categories,
                  ),
                  SizedBox(height: 12.h),
                  BlocListener<SpecialityBloc, SpecialityState>(
                    listener: (context, state) {
                      if (state is SpecialityLoaded) {
                        final selectedSpecialities =
                            state.specialities.firstWhere((d) => d.isSelected);
                        context
                            .read<DoctorBloc>()
                            .add(LoadDoctorsBySpeciality(selectedSpecialities));
                      }
                    },
                    child: BlocBuilder<SpecialityBloc, SpecialityState>(
                      builder: (context, state) {
                        if (state is SpecialityLoading) {
                          return const Center(child: Loader());
                        } else if (state is SpecialityLoaded) {
                          final specialities = state.specialities;
                          return SizedBox(
                            height: 60.h,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: specialities.length,
                              separatorBuilder: (_, __) =>
                                  SizedBox(width: 40.w),
                              itemBuilder: (context, index) {
                                final spec = specialities[index];
                                return SelectableCategories(
                                  isSelected: spec.isSelected,
                                  svgUrl: spec.iconUrl,
                                  onTap: () {
                                    context
                                        .read<SpecialityBloc>()
                                        .add(SelectSpeciality(spec));
                                  },
                                );
                              },
                            ),
                          );
                        } else if (state is SpecialityError) {
                          return Center(
                            child: RetryWidget(
                              onRetry: () {
                                context
                                    .read<SpecialityBloc>()
                                    .add(LoadSpecialities());
                              },
                            ),
                          );
                        } else {
                          return const SizedBox();
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 20.h),
                  BlocBuilder<DoctorBloc, DoctorState>(
                    builder: (context, state) {
                      if (state is DoctorLoading) {
                        return const Center(child: Loader());
                      } else if (state is DoctorsLoaded) {
                        final doctors = state.doctors;
                        return Expanded(
                          child: ListView.separated(
                            itemCount: doctors.length,
                            separatorBuilder: (_, __) => SizedBox(height: 20.h),
                            itemBuilder: (context, index) {
                              final doc = doctors[index];
                              return DoctorInfoWidget(
                                doctorInfo: doc,
                                onTap: () {
                                  context.push(Routes.userBookingPath,
                                      extra: doc);
                                },
                              );
                            },
                          ),
                        );
                      } else {
                        return const SizedBox();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
