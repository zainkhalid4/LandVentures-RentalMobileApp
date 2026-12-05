import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';

class CommercialRoomsWidget extends StatelessWidget {
  const CommercialRoomsWidget({
    Key? key,
    required this.text,
    this.borderColor = AppColors.grey,
    this.textColor = AppColors.grey,
    this.width = 150,
    this.height = 45,
  }) : super(key: key);
  final String text;

  final Color? borderColor;
  final Color? textColor;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: height /*45*/,
      width: width /*150*/,
      decoration: BoxDecoration(
          border: Border.all(
            color: borderColor!,
          ),
          color: AppColors.lightGrey,
          borderRadius: BorderRadius.circular(25)),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(color: textColor, fontSize: 14),
      ),
    );
  }
}
