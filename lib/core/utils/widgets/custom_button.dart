import 'package:flutter/material.dart';
import 'package:fruitshub/constants.dart';
import 'package:fruitshub/core/utils/app_colors.dart';

class CustomButton extends StatelessWidget {
  const new({super.key, required this.onPressed, required this.text});

  final VoidCallback onPressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: TextButton(
        onPressed: onPressed,
        child: Text(text, style: const TextStyle(color: Colors.white)),
        style: TextButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(kHorizontalPadding),
          ),
        ),
      ),
    );
  }
}
