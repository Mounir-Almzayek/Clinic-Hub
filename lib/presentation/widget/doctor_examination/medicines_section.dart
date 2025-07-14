import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/presentation/widget/doctor_examination/number_selector.dart';
import 'package:project1/generated/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/medicine_suggestion/medicine_suggestion_bloc.dart';
import 'package:project1/data/models/medicine_suggestion_response.dart';
import 'package:project1/presentation/widget/custom_text_field.dart';
import 'package:project1/presentation/widget/suggestion_field.dart';

class MedicinesSection extends StatefulWidget {
  final MedicineSuggestionResponse initialMedicine;
  final int initialDoseCount;
  final int initialIntervalHours;
  final String initialDescription;
  final void Function(MedicineSuggestionResponse medicine, int doseCount,
      int intervalHours, String description)? onChanged;
  final VoidCallback? onRemove;
  final int? index;

  const MedicinesSection({
    super.key,
    required this.initialMedicine,
    required this.initialDoseCount,
    required this.initialIntervalHours,
    required this.initialDescription,
    this.onChanged,
    this.onRemove,
    this.index,
  });

  @override
  State<MedicinesSection> createState() => _MedicinesSectionState();
}

class _MedicinesSectionState extends State<MedicinesSection> {
  late TextEditingController nameController;
  late TextEditingController descriptionController;
  late ValueNotifier<int> doseCount;
  late ValueNotifier<int> intervalHours;
  MedicineSuggestionResponse? selectedMedicine;
  bool showAddButton = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.initialMedicine.name);
    descriptionController =
        TextEditingController(text: widget.initialDescription);
    doseCount = ValueNotifier<int>(widget.initialDoseCount);
    intervalHours = ValueNotifier<int>(widget.initialIntervalHours);
    selectedMedicine = widget.initialMedicine;
    nameController.addListener(_onNameChanged);
  }

  @override
  void dispose() {
    nameController.removeListener(_onNameChanged);
    nameController.dispose();
    descriptionController.dispose();
    doseCount.dispose();
    intervalHours.dispose();
    super.dispose();
  }

  void _onNameChanged() {
    final pattern = nameController.text.trim();
    if (pattern.isEmpty) {
      setState(() {
        showAddButton = false;
      });
      return;
    }
    final bloc = context.read<MedicineSuggestionBloc>();
    bloc.add(MedicineSuggestionQueryChanged(pattern));
  }

  void _addNewMedicine() async {
    final medicineName = nameController.text.trim();
    if (medicineName.isEmpty) return;

    final bloc = context.read<MedicineSuggestionBloc>();
    bloc.add(MedicineSuggestionAddRequested(medicineName));
  }

  void _notifyChange() {
    final medicine = selectedMedicine ??
        MedicineSuggestionResponse(id: 0, name: nameController.text.trim());
    widget.onChanged?.call(medicine, doseCount.value, intervalHours.value,
        descriptionController.text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MedicineSuggestionBloc, MedicineSuggestionState>(
      listener: (context, state) {
        if (state.status == MedicineSuggestionStatus.added &&
            state.addedMedicine != null) {
          setState(() {
            selectedMedicine = state.addedMedicine!;
            nameController.text = state.addedMedicine!.name;
            showAddButton = false;
          });
          _notifyChange();
        }
      },
      child: BlocBuilder<MedicineSuggestionBloc, MedicineSuggestionState>(
        builder: (context, state) {
          // تحديث showAddButton بناءً على حالة الـ bloc
          if (state.status == MedicineSuggestionStatus.loaded) {
            showAddButton = state.suggestions.isEmpty;
          } else if (state.status == MedicineSuggestionStatus.initial) {
            showAddButton = false;
          }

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
                          ? "${S.of(context).medicine}  ${widget.index! + 1}"
                          : S.of(context).medicine,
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
                SuggestionField(
                  controller: nameController,
                  hintText: S.of(context).enterMedicineName,
                  onChanged: (val) {
                    _notifyChange();
                  },
                  onMedicineSelected: (medicine) {
                    setState(() {
                      selectedMedicine = medicine;
                      showAddButton = false;
                    });
                    _notifyChange();
                  },
                  onAddNew: _addNewMedicine,
                ),
                SizedBox(height: 14.h),
                CustomTextField(
                  controller: descriptionController,
                  hintText: S.of(context).enterMedicineDescription,
                  keyboardType: TextInputType.text,
                  onChanged: (val) => _notifyChange(),
                ),
                SizedBox(height: 14.h),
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
        },
      ),
    );
  }
}
