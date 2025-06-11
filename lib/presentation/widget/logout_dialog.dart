import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/logout/logout_bloc.dart';
import 'package:project1/business_logic/logout/logout_event.dart';
import 'package:project1/business_logic/logout/logout_state.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    return BlocProvider(
      create: (context) => LogoutBloc(),
      child: BlocConsumer<LogoutBloc, LogoutState>(
        listener: (context, state) {
          if (state is LogoutSuccess) {
            context.pop(); // Close dialog
            // Navigate to login screen and clear all previous routes
            context.go(Routes.loginPath);
          } else if (state is LogoutFailure) {
            // Show error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(appLocalizations.youWantToLogOut,
                  style: AppTextStyles.language(context)
                      .copyWith(fontSize: 20.sp)),
              SizedBox(height: 20.h),
              Text(appLocalizations.progressWillBeSaved,
                  style: AppTextStyles.language(context)
                      .copyWith(color: AppColors.mediumGray)),
              SizedBox(height: 40.h),
              CustomGreenButton(
                onTap: () {
                  context.read<LogoutBloc>().add(SendLogoutRequest());
                },
                isLoading: state is LogoutLoading,
                buttonText: appLocalizations.ok,
              )
            ],
          );
        },
      ),
    );
  }
}
