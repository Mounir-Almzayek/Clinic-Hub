import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/payment/payment_bloc.dart';
import 'package:project1/business_logic/payment/payment_event.dart';
import 'package:project1/business_logic/payment/payment_state.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';

class PaymentDialog extends StatefulWidget {
  final int appointmentId;
  final String doctorName;
  final String date;
  final String startTime;
  final String endTime;
  final String sessionCost;

  const PaymentDialog({
    super.key,
    required this.appointmentId,
    required this.doctorName,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.sessionCost,
  });

  @override
  State<PaymentDialog> createState() => _PaymentDialogState();
}

class _PaymentDialogState extends State<PaymentDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = S.of(context);
    return Center(
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: AppColors.darkGreen.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_circle,
                          size: 32.w,
                          color: AppColors.darkGreen,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        t.congratulations,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.language(context).copyWith(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGreen,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        t.appointmentConfirmedRange(
                          widget.doctorName,
                          widget.date,
                          widget.startTime,
                          widget.endTime,
                          widget.sessionCost,
                        ),
                        textAlign: TextAlign.center,
                        style: AppTextStyles.language(context).copyWith(
                          height: 1.5,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.dark,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      BlocConsumer<PaymentBloc, PaymentState>(
                        listener: (context, state) {
                          if (state is PaymentSuccess) {
                            // Show success message in green
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  state.message,
                                  style: const TextStyle(color: Colors.white),
                                ),
                                backgroundColor: AppColors.darkGreen,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                            // Close dialog after showing message
                            Future.delayed(const Duration(seconds: 2), () {
                              Navigator.of(context).pop('success');
                            });
                          } else if (state is PaymentError) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(state.message),
                                backgroundColor: AppColors.red,
                              ),
                            );
                          }
                        },
                        builder: (context, state) {
                          return Column(
                            children: [
                              CustomGreenButton(
                                onTap: state is PaymentLoading
                                    ? null
                                    : () {
                                        context.read<PaymentBloc>().add(
                                              PayAppointment(
                                                appointmentId:
                                                    widget.appointmentId,
                                              ),
                                            );
                                      },
                                isLoading: state is PaymentLoading,
                                buttonText: state is PaymentLoading
                                    ? t.processingPayment
                                    : t.payNow,
                              ),
                              SizedBox(height: 12.h),
                              CustomGreenButton(
                                onTap: state is PaymentLoading
                                    ? null
                                    : () {
                                        Navigator.of(context).pop('payLater');
                                      },
                                isLoading: false,
                                buttonText: t.payAtExamination,
                                disabled: state is PaymentLoading,
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

Future<String?> showPaymentDialog(
  BuildContext context, {
  required int appointmentId,
  required String doctorName,
  required String date,
  required String startTime,
  required String endTime,
  required String sessionCost,
}) {
  return showGeneralDialog<String?>(
    context: context,
    barrierDismissible: false,
    barrierLabel: "Payment Dialog",
    barrierColor: Colors.black.withValues(alpha: 0.5),
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, anim1, anim2) {
      return BlocProvider(
        create: (context) => PaymentBloc(),
        child: PaymentDialog(
          appointmentId: appointmentId,
          doctorName: doctorName,
          date: date,
          startTime: startTime,
          endTime: endTime,
          sessionCost: sessionCost,
        ),
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      return ScaleTransition(
        scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        child: FadeTransition(opacity: animation, child: child),
      );
    },
  );
}
