import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';

class ResidentialWidget extends StatelessWidget {
  const ResidentialWidget({
    Key? key,
    required this.text,
    this.iconData,
    this.borderColor = AppColors.grey,
    this.textColor = AppColors.grey,
    this.width = 150,
    this.height = 45,
  }) : super(key: key);
  final String text;
  final IconData? iconData;
  final Color? borderColor;
  final Color? textColor;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
          border: Border.all(
            color: borderColor!,
          ),
          color: AppColors.lightGrey,
          borderRadius: BorderRadius.circular(12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(iconData, color: textColor, size: 20),
          const SizedBox(
            width: 5,
          ),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(color: textColor, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
