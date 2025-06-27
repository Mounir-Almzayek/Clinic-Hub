import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/widget/doctor_prescription/number_selector.dart';
import 'package:project1/generated/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/medicine_suggestion/medicine_suggestion_bloc.dart';
import 'package:project1/presentation/widget/suggestion_field.dart';

class MedicinesSection extends StatefulWidget {
  final String initialName;
  final int initialDoseCount;
  final int initialIntervalHours;
  final void Function(String name, int doseCount, int intervalHours)? onChanged;
  final VoidCallback? onRemove;
  final int? index;
  const MedicinesSection({
    super.key,
    required this.initialName,
    required this.initialDoseCount,
    required this.initialIntervalHours,
    this.onChanged,
    this.onRemove,
    this.index,
  });

  @override
  State<MedicinesSection> createState() => _MedicinesSectionState();
}

class _MedicinesSectionState extends State<MedicinesSection> {
  late TextEditingController nameController;
  late ValueNotifier<int> doseCount;
  late ValueNotifier<int> intervalHours;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.initialName);
    doseCount = ValueNotifier<int>(widget.initialDoseCount);
    intervalHours = ValueNotifier<int>(widget.initialIntervalHours);
  }

  @override
  void dispose() {
    nameController.dispose();
    doseCount.dispose();
    intervalHours.dispose();
    super.dispose();
  }

  void _notifyChange() {
    widget.onChanged?.call(
      nameController.text,
      doseCount.value,
      intervalHours.value,
    );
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
                'assets/Pharmacy Symbol.svg',
                width: 35.w,
                height: 35.h,
              ),
              SizedBox(width: 8.w),
              Text(
                widget.index != null
                    ? "${S.of(context).medicine} ${widget.index! + 1}"
                    : S.of(context).medicine,
                style: AppTextStyles.language(context).copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              if (widget.onRemove != null)
                IconButton(
                  icon: const Icon(Icons.delete, color: AppColors.red),
                  onPressed: widget.onRemove,
                ),
            ],
          ),
          SizedBox(height: 18.h),
          SuggestionField(
            controller: nameController,
            hintText: S.of(context).enterMedicineName,
            fetchSuggestions: (pattern) async {
              final bloc = context.read<MedicineSuggestionBloc>();
              bloc.add(MedicineSuggestionQueryChanged(pattern));
              final state = bloc.state;
              if (state.status == MedicineSuggestionStatus.loaded) {
                return state.suggestions.map((e) => e.name).toList();
              }
              return [];
            },
            onChanged: (_) => _notifyChange(),
          ),
          SizedBox(height: 16.h),
          NumberSelector(
            label: S.of(context).numberOfDoses,
            valueNotifier: doseCount,
          ),
          NumberSelector(
            label: S.of(context).intervalInHours,
            valueNotifier: intervalHours,
          ),
          ValueListenableBuilder<int>(
            valueListenable: doseCount,
            builder: (_, __, ___) {
              _notifyChange();
              return const SizedBox.shrink();
            },
          ),
          ValueListenableBuilder<int>(
            valueListenable: intervalHours,
            builder: (_, __, ___) {
              _notifyChange();
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
