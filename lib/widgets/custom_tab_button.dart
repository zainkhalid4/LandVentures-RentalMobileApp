import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';

class CustomTabButton extends StatelessWidget {
  CustomTabButton({
    Key? key,
    required this.text,
    this.textColor = Colors.white,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w600,
    required this.onTap,
    this.color = AppColors.darkBlue,
  }) : super(key: key);
  final String text;
  Color? textColor;

  final double? fontSize;

  Color? color;
  FontWeight? fontWeight;
  void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 9),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: fontWeight,
            fontFamily: 'SF Pro Text',
          ),
        ),
      ),
    );
  }
}