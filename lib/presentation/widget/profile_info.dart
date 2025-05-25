import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project1/app/styles/app_text_styles.dart';

class profile_info extends StatelessWidget {
  final String svgPath;
  final String title;
  final VoidCallback? onTap;

  const profile_info({
    super.key,
    required this.svgPath,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: SvgPicture.asset(
        svgPath,
      ),
      title: Text(
        title,
        style: AppTextStyles.language(context),
      ),
    );
  }
}
