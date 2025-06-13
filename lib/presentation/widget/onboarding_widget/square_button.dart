import 'package:flutter/material.dart';
import 'package:project1/app/styles/app_colors.dart';

class SquareButton extends StatelessWidget {
  final Icon icon;
  final VoidCallback onPressed;

  const SquareButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.brightWhite,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: icon,
        onPressed: onPressed,
        iconSize: 24,
      ),
    );
  }
}