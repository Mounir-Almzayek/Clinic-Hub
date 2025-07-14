import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/widget/custom_text_field.dart';
import 'package:project1/generated/l10n.dart';

class DiagnosisSection extends StatefulWidget {
  final String initialName;
  final String initialType;
  final String initialDescription;
  final void Function(String name, String type, String description)? onChanged;
  final VoidCallback? onRemove;
  final int? index;
  const DiagnosisSection({
    super.key,
    required this.initialName,
    required this.initialType,
    required this.initialDescription,
    this.onChanged,
    this.onRemove,
    this.index,
  });

  @override
  State<DiagnosisSection> createState() => _DiagnosisSectionState();
}

class _DiagnosisSectionState extends State<DiagnosisSection> {
  late TextEditingController nameController;
  late TextEditingController typeController;
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.initialName);
    typeController = TextEditingController(text: widget.initialType);
    descriptionController =
        TextEditingController(text: widget.initialDescription);
  }

  @override
  void dispose() {
    nameController.dispose();
    typeController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/Stethoscope.svg',
                width: 35.w,
                height: 35.h,
              ),
              SizedBox(width: 8.w),
              Text(
                widget.index != null
                    ? "${S.of(context).diagnosis} ${widget.index! + 1}"
                    : S.of(context).diagnosis,
                style: AppTextStyles.language(context).copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              if (widget.onRemove != null)
                IconButton(
                  icon: Icon(Icons.delete, color: AppColors.red),
                  onPressed: widget.onRemove,
                ),
            ],
          ),
          SizedBox(height: 18.h),
          CustomTextField(
            controller: nameController,
            hintText: S.of(context).enterDiagnosisName,
            keyboardType: TextInputType.name,
            onChanged: (val) => widget.onChanged
                ?.call(val, typeController.text, descriptionController.text),
          ),
          SizedBox(height: 12.h),
          CustomTextField(
            controller: typeController,
            hintText: S.of(context).enterDiagnosisType,
            keyboardType: TextInputType.name,
            onChanged: (val) => widget.onChanged
                ?.call(nameController.text, val, descriptionController.text),
          ),
          SizedBox(height: 12.h),
          CustomTextField(
            controller: descriptionController,
            hintText: S.of(context).enterDiagnosisDescription,
            keyboardType: TextInputType.text,
            onChanged: (val) => widget.onChanged
                ?.call(nameController.text, typeController.text, val),
          ),
        ],
      ),
    );
  }
}
