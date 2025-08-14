import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/presentation/widget/loader.dart';

class SelectableCategories extends StatelessWidget {
  final bool isSelected;
  final String imageUrl;
  final VoidCallback onTap;
  final double size;

  const SelectableCategories({
    super.key,
    required this.isSelected,
    required this.imageUrl,
    required this.onTap,
    this.size = 64.0,
  });

  bool get isSvg => imageUrl.toLowerCase().endsWith('.svg');

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48.w,
        height: 48.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? AppColors.darkGreen : AppColors.brightWhite,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: isSvg
              ? SvgPicture.network(
                  imageUrl,
                  width: size * 0.5,
                  height: size * 0.5,
                  color: isSelected ? AppColors.brightWhite : AppColors.dark,
                  placeholderBuilder: (context) => const Loader(),
                )
              : Image.network(
                  imageUrl,
                  width: size * 0.5,
                  height: size * 0.5,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Loader();
                  },
                  errorBuilder: (context, error, stackTrace) => Icon(
                    Icons.image_not_supported,
                    size: size * 0.4,
                    color: AppColors.mediumGray,
                  ),
                ),
        ),
      ),
    );
  }
}
