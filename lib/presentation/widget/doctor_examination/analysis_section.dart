import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/widget/custom_text_field.dart';
import 'package:project1/generated/l10n.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class AnalysisSection extends StatefulWidget {
  final String initialName;
  final String initialImagePath;
  final String initialDescription;
  final void Function(String name, String imagePath, String description)?
      onChanged;
  final VoidCallback? onRemove;
  final int? index;
  const AnalysisSection({
    super.key,
    required this.initialName,
    required this.initialImagePath,
    required this.initialDescription,
    this.onChanged,
    this.onRemove,
    this.index,
  });

  @override
  State<AnalysisSection> createState() => _AnalysisSectionState();
}

class _AnalysisSectionState extends State<AnalysisSection> {
  late TextEditingController nameController;
  late TextEditingController descriptionController;
  late String imagePath;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.initialName);
    descriptionController =
        TextEditingController(text: widget.initialDescription);
    imagePath = widget.initialImagePath;
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        imagePath = picked.path;
      });
      widget.onChanged
          ?.call(nameController.text, imagePath, descriptionController.text);
    }
  }

  void _removeImage() {
    setState(() {
      imagePath = '';
    });
    widget.onChanged
        ?.call(nameController.text, imagePath, descriptionController.text);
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
                'assets/Test Tube.svg',
                width: 35.w,
                height: 35.h,
              ),
              SizedBox(width: 8.w),
              Text(
                widget.index != null
                    ? "${S.of(context).analysis} ${widget.index! + 1}"
                    : S.of(context).analysis,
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
            hintText: S.of(context).enterAnalysisName,
            keyboardType: TextInputType.name,
            onChanged: (val) => widget.onChanged
                ?.call(val, imagePath, descriptionController.text),
          ),
          SizedBox(height: 14.h),
          CustomTextField(
            controller: descriptionController,
            hintText: S.of(context).enterAnalysisDescription,
            keyboardType: TextInputType.text,
            onChanged: (val) =>
                widget.onChanged?.call(nameController.text, imagePath, val),
          ),
          SizedBox(height: 14.h),
          Row(
            children: [
              if (imagePath.isNotEmpty)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: Image.file(
                        File(imagePath),
                        width: 80.w,
                        height: 80.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: _removeImage,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.close, color: Colors.red, size: 20),
                        ),
                      ),
                    ),
                  ],
                )
              else
                OutlinedButton.icon(
                  onPressed: _pickImage,
                  icon: Icon(
                    Icons.attach_file,
                    color: AppColors.darkGreen,
                  ),
                  label: Text(
                    S.of(context).uploadAnalysisImage,
                    style: AppTextStyles.language(context).copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.darkGreen,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
