import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/presentation/widget/loader.dart';
import '../../../app/routes/app_routes.dart';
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
import '../../widget/retry_widget.dart';

class UserSearchScreen extends StatelessWidget {
  const UserSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);
    final isRtl = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section with Background
            SizedBox(
              height: 340.h,
              width: double.infinity,
              child: Stack(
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

                  // AI Chat Button
                  Positioned(
                    top: 40.h,
                    left: isRtl ? 20.w : null,
                    right: isRtl ? null : 20.w,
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

                  // Title
                  Positioned(
                    top: 65.h,
                    left: isRtl ? 20.w : 20.w,
                    right: isRtl ? 20.w : 20.w,
                    child: Text(
                      appLocalizations.findTopDoctor,
                      style: AppTextStyles.language(context).copyWith(
                        color: Colors.white,
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w800,
                      ),
                      textDirection:
                          isRtl ? TextDirection.rtl : TextDirection.ltr,
                    ),
                  ),

                  // Search Field
                  Positioned(
                    bottom: 55.h,
                    left: 20.w,
                    right: 20.w,
                    child: CustomSearchField(
                      controller: TextEditingController(),
                      onChanged: (query) {
                        context.read<DoctorBloc>().add(SearchDoctors(query));
                      },
                    ),
                  ),
                ],
              ),
            ),
            // Content Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),

                  // Categories Section
                  SectionTitle(
                    text: appLocalizations.categories,
                  ),
                  SizedBox(height: 12.h),

                  // Specialities List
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
                                  imageUrl: spec.iconUrl,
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

                  SizedBox(height: 30.h),

                  // Doctors List Section
                  BlocBuilder<DoctorBloc, DoctorState>(
                    builder: (context, state) {
                      if (state is DoctorLoading) {
                        return const Center(child: Loader());
                      } else if (state is DoctorsLoaded) {
                        final doctors = state.doctors;
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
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
                        );
                      } else {
                        return const SizedBox();
                      }
                    },
                  ),

                  SizedBox(height: 30.h), // Bottom padding
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
