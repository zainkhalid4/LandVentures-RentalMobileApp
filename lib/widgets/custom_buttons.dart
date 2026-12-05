import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';

class CustomButtons extends StatelessWidget {
  CustomButtons({
    Key? key,
    required this.onPressed,
    this.text,
    this.isBorder = false,
    this.backgroundColor = AppColors.darkBlue,
    this.textColor = Colors.white,
    this.radius = 10,
    this.showIconButton = false,
    this.widget,
    this.suffixWidget,
    this.height = 55,
    this.minWidth = 250,
  }) : super(key: key);
  final VoidCallback onPressed;
  final String? text;
  final bool? isBorder;
  final Color? backgroundColor;
  final Color? textColor;
  final double? radius;
  double? height;
  double? minWidth;
  final bool showIconButton;
  final Widget? widget;
  final Widget? suffixWidget;

  @override
  Widget build(BuildContext context) {
    return showIconButton == true
        ? MaterialButton(
      elevation: 0,
      height: height,
      minWidth: minWidth,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius!),
        side: isBorder == true
            ? const BorderSide(color: AppColors.darkBlue, width: 1)
            : BorderSide.none,
      ),
      onPressed: onPressed,
      color: backgroundColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            child: widget,
          ),
          text != null? const SizedBox(width: 10):const SizedBox(),
          text != null
              ? Text(
            text!,
            style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.w700),
          )
              : const SizedBox(),
          Container(
            child: suffixWidget,
          ),
        ],
      ),
    )
        : MaterialButton(
      elevation: 0,
      height: height,
      minWidth: minWidth,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius!),
        side: isBorder == true
            ? const BorderSide(color: AppColors.darkBlue, width: 1)
            : BorderSide.none,
      ),
      onPressed: onPressed,
      color: backgroundColor,
      child: Text(
        text!,
        style: TextStyle(
            color: textColor, fontSize: 16, fontWeight: FontWeight.w700),
      ),
    );
  }
}
