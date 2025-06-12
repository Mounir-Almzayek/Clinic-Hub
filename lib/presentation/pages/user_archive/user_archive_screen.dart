import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/enums/appointment_status.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/business_logic/archive/archive_cubit.dart';
import 'package:project1/data/models/appointment_response.dart';
import 'package:project1/data/models/recipe_response.dart';
import 'package:project1/data/models/diagnosis_response.dart';
import 'package:project1/data/models/analysis_response.dart';
import 'package:project1/presentation/widget/custom_search_field.dart';
import '../../../app/enums/empty_state.dart';
import '../../../business_logic/archive/archive_state.dart';
import '../../widget/appointment_card.dart';
import '../../widget/appointment_status_selection_widget.dart';
import '../../widget/empty_state_widget.dart';
import '../../widget/delete_confirmation_dialog.dart';

class UserArchiveScreen extends StatelessWidget {
  final TextEditingController _searchController = TextEditingController();

  final List<AppointmentResponse> upcomingAppointments = [
    AppointmentResponse(
      1,
      "د. أحمد محمد",
      "محمد علي",
      "2024-03-20 10:00",
      RecipeResponse(
        [],
        [],
      ),
      "upcoming",
    ),
    AppointmentResponse(
      3,
      "د. سارة خالد",
      "محمد علي",
      "2024-03-22 14:30",
      RecipeResponse(
        [],
        [],
      ),
      "upcoming",
    ),
  ];

  final List<AppointmentResponse> completedAppointments = [
    AppointmentResponse(
      3,
      "د. عمر حسن",
      "محمد علي",
      "2024-03-15 09:00",
      RecipeResponse(
        [
          DiagnosisResponse("صداع نصفي", "مؤقت"),
          DiagnosisResponse("إرهاق", "مزمن"),
          DiagnosisResponse("أرق", "مؤقت"),
          DiagnosisResponse("توتر", "مزمن"),
          DiagnosisResponse("آلام في الظهر", "مؤقت"),
        ],
        [
          AnalysisResponse("تحليل دم شامل"),
          AnalysisResponse("تحليل فيتامين د"),
          AnalysisResponse("تحليل هرمونات"),
          AnalysisResponse("تحليل وظائف الكبد"),
          AnalysisResponse("تحليل وظائف الكلى"),
        ],
      ),
      "completed",
    ),
    AppointmentResponse(
      4,
      "د. ليلى أحمد",
      "محمد علي",
      "2024-03-10 11:30",
      RecipeResponse(
        [
          DiagnosisResponse("التهاب في الحلق", "مؤقت"),
          DiagnosisResponse("سعال", "مؤقت"),
          DiagnosisResponse("حمى", "مؤقت"),
          DiagnosisResponse("ضعف في المناعة", "مزمن"),
        ],
        [
          AnalysisResponse("تحليل دم شامل"),
          AnalysisResponse("تحليل فيروس كورونا"),
          AnalysisResponse("تحليل وظائف الرئة"),
          AnalysisResponse("تحليل المناعة"),
        ],
      ),
      "completed",
    ),
    AppointmentResponse(
      5,
      "د. خالد محمود",
      "محمد علي",
      "2024-03-05 15:00",
      RecipeResponse(
        [
          DiagnosisResponse("ارتفاع ضغط الدم", "مزمن"),
          DiagnosisResponse("سكري", "مزمن"),
          DiagnosisResponse("كوليسترول مرتفع", "مزمن"),
          DiagnosisResponse("بدانة", "مزمن"),
        ],
        [
          AnalysisResponse("تحليل سكر الدم"),
          AnalysisResponse("تحليل الكوليسترول"),
          AnalysisResponse("تحليل وظائف القلب"),
          AnalysisResponse("تحليل الدهون الثلاثية"),
        ],
      ),
      "completed",
    ),
    AppointmentResponse(
      6,
      "د. نورا سعيد",
      "محمد علي",
      "2024-02-28 10:30",
      RecipeResponse(
        [
          DiagnosisResponse("التهاب في المفاصل", "مزمن"),
          DiagnosisResponse("خشونة في الركبة", "مزمن"),
          DiagnosisResponse("آلام في العضلات", "مؤقت"),
          DiagnosisResponse("ضعف في العظام", "مزمن"),
        ],
        [
          AnalysisResponse("تحليل فيتامين د"),
          AnalysisResponse("تحليل الكالسيوم"),
          AnalysisResponse("تحليل وظائف العظام"),
          AnalysisResponse("تحليل الالتهابات"),
        ],
      ),
      "completed",
    ),
  ];

  UserArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ArchiveCubit, ArchiveState>(
      builder: (context, state) {
        final currentAppointments =
            state.selectedStatus == AppointmentStatus.upcoming
                ? upcomingAppointments
                : completedAppointments;

        return Scaffold(
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                CustomSearchField(
                  controller: _searchController,
                ),
                SizedBox(height: 30.h),
                AppointmentStatusSelectionWidget(
                  onSelectionChanged: (status) {
                    context.read<ArchiveCubit>().changeStatus(status);
                  },
                ),
                SizedBox(height: 30.h),
                Expanded(
                  child: (currentAppointments.isEmpty)
                      ? state.selectedStatus == AppointmentStatus.upcoming
                          ? const EmptyStateWidget(
                              state: EmptyState.noAppointments,
                            )
                          : const EmptyStateWidget(
                              state: EmptyState.noPreviousMedicalRecord,
                            )
                      : ListView.builder(
                          itemCount: currentAppointments.length,
                          itemBuilder: (context, index) {
                            final appointment = currentAppointments[index];
                            final appointmentWidget = AppointmentCard(
                              name: appointment.doctorName,
                              date: appointment.date,
                              onTap: appointment.status == "completed"
                                  ? () {
                                      context.pushNamed(
                                        Routes.userRecipeDetails,
                                        extra: appointment.recipe,
                                      );
                                    }
                                  : null,
                            );

                            if (state.selectedStatus ==
                                AppointmentStatus.upcoming) {
                              final isRtl = Localizations.localeOf(context)
                                      .languageCode ==
                                  'ar';
                              return Padding(
                                padding: EdgeInsets.only(bottom: 15.h),
                                child: Dismissible(
                                  key: ValueKey(appointment.doctorName +
                                      appointment.date),
                                  direction: DismissDirection.endToStart,
                                  confirmDismiss: (_) async {
                                    final bool? shouldDelete =
                                        await showDialog<bool>(
                                      context: context,
                                      builder: (context) =>
                                          DeleteConfirmationDialog(
                                        onConfirm: () {
                                          Navigator.of(context).pop(true);
                                        },
                                      ),
                                    );
                                    return shouldDelete ?? false;
                                  },
                                  onDismissed: (_) {
                                    // TODO: Implement delete functionality
                                  },
                                  background: Container(
                                    alignment: isRtl
                                        ? Alignment.centerLeft
                                        : Alignment.centerRight,
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 20.w),
                                    decoration: BoxDecoration(
                                      color: AppColors.red,
                                      borderRadius: BorderRadius.circular(16.r),
                                    ),
                                    child: SvgPicture.asset(
                                      'assets/trash-2.svg',
                                      width: 24.w,
                                      height: 24.h,
                                      colorFilter: const ColorFilter.mode(
                                          Colors.white, BlendMode.srcIn),
                                    ),
                                  ),
                                  child: appointmentWidget,
                                ),
                              );
                            }

                            return Padding(
                              padding: EdgeInsets.only(bottom: 15.h),
                              child: appointmentWidget,
                            );
                          },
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
