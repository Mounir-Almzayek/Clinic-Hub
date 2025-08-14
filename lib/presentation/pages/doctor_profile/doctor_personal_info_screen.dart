import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/business_logic/doctor_image_upload/doctor_image_upload_bloc.dart';
import 'package:project1/data/models/doctor_response.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_app_bar.dart';
import 'package:project1/presentation/widget/loader.dart';

class DoctorPersonalInfoScreen extends StatefulWidget {
  final DoctorResponse doctorInfo;

  const DoctorPersonalInfoScreen({
    super.key,
    required this.doctorInfo,
  });

  @override
  State<DoctorPersonalInfoScreen> createState() =>
      _DoctorPersonalInfoScreenState();
}

class _DoctorPersonalInfoScreenState extends State<DoctorPersonalInfoScreen> {
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    final t = S.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: t.personalInfo,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Image Section
            Center(
              child: Column(
                children: [
                  Container(
                    width: 120.w,
                    height: 120.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.darkGreen.withValues(alpha: 0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: widget.doctorInfo.imageUrl.isNotEmpty
                          ? Image.network(
                              widget.doctorInfo.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: AppColors.lightGreen,
                                  child: Icon(
                                    Icons.person,
                                    size: 60.w,
                                    color: AppColors.darkGreen,
                                  ),
                                );
                              },
                            )
                          : Container(
                              color: AppColors.lightGreen,
                              child: Icon(
                                Icons.person,
                                size: 60.w,
                                color: AppColors.darkGreen,
                              ),
                            ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  BlocConsumer<DoctorImageUploadBloc, DoctorImageUploadState>(
                    listener: (context, state) {
                      if (state is DoctorImageUploadSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(t.imageUploaded),
                            backgroundColor: AppColors.darkGreen,
                          ),
                        );
                      } else if (state is DoctorImageUploadFailure) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(t.imageUploadFailed),
                            backgroundColor: AppColors.red,
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      return CustomGreenButton(
                        onTap: state is DoctorImageUploadLoading
                            ? null
                            : _pickImage,
                        isLoading: state is DoctorImageUploadLoading,
                        buttonText: t.changeImage,
                      );
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 40.h),

            _buildInfoCard(
              title: t.specialization,
              subtitle: widget.doctorInfo.specialization,
            ),

            SizedBox(height: 20.h),

            _buildInfoCard(
              title: t.phoneNumber,
              subtitle:widget.doctorInfo.number  ,
            ),

            SizedBox(height: 20.h),

            _buildInfoCard(
              title: '${widget.doctorInfo.consultationDuration} ${t.minutes}',
              subtitle: t.consultationDuration,
            ),

            if (widget.doctorInfo.escapeCounter != null) ...[
              SizedBox(height: 20.h),
              _buildInfoCard(
                title: '${widget.doctorInfo.escapeCounter}',
                subtitle: t.escapeCounter,
              ),
            ],

            SizedBox(height: 30.h),

            // Biography Section
            if (widget.doctorInfo.bio.isNotEmpty) ...[
              Text(
                t.biography,
                style: AppTextStyles.language(context).copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.dark,
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppColors.lightGray.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.lightGray.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  widget.doctorInfo.bio,
                  style: AppTextStyles.language(context).copyWith(
                    fontSize: 14.sp,
                    color: AppColors.dark,
                    height: 1.5,
                  ),
                ),
              ),
            ] else ...[
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.description_outlined,
                      size: 48.w,
                      color: AppColors.mediumGray,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      t.noBiography,
                      style: AppTextStyles.language(context).copyWith(
                        fontSize: 14.sp,
                        color: AppColors.mediumGray,
                      ),
                    ),
                  ],
                ),
              ),
            ],

            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.language(context).copyWith(
              fontSize: 14.sp,
              color: AppColors.dark,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            subtitle,
            style: AppTextStyles.language(context).copyWith(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.mediumGray,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (image != null) {
        context.read<DoctorImageUploadBloc>().add(
              UploadDoctorImage(
                imagePath: image.path,
                doctorId: widget.doctorInfo.id,
              ),
            );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: $e'),
          backgroundColor: AppColors.red,
        ),
      );
    }
  }
}

class CustomGreenButton extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isLoading;
  final String buttonText;

  const CustomGreenButton({
    super.key,
    this.onTap,
    this.isLoading = false,
    required this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.darkGreen,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.darkGreen.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: isLoading
            ? SizedBox(
                width: 20.w,
                height: 20.w,
                child: const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Text(
                buttonText,
                style: AppTextStyles.language(context).copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}
