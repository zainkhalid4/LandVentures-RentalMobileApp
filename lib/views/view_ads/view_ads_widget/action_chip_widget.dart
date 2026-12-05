import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';

class CustomActionChip extends StatelessWidget {
  const CustomActionChip({super.key, required this.labelText, this.onPressed, this.buttonColor,});
final String labelText;
final void Function()? onPressed;
final Color? buttonColor;
  @override
  Widget build(BuildContext context) {
    return  ActionChip(

      onPressed: onPressed,
      clipBehavior: Clip.none,
      disabledColor: AppColors.grey,
      backgroundColor: buttonColor,
      label: Text(
        labelText,
        style: const TextStyle(
          color: AppColors.darkBlue,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),

    );
  }
}
