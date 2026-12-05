import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/widgets/custom_buttons.dart';

void customDialog(
  String title,
  String content,
  void Function() onPressed,
) {
  showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        actionsAlignment: MainAxisAlignment.center,
        title: Container(
          padding: const EdgeInsets.all(15),
          // width: Get.width,
          decoration: const BoxDecoration(
            color: AppColors.darkBlue,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.0),
              topRight: Radius.circular(10.0),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            ),
          ),
        ),
        titlePadding: EdgeInsets.zero,
        content: Text(
          content,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        actions: [
          CustomButtons(
            minWidth: 120,
            radius: 7,
            height: 40,
            onPressed: onPressed,
            text: 'Yes',
          ),
          CustomButtons(
            backgroundColor: AppColors.white,
            isBorder: true,
            textColor: Colors.black,
            minWidth: 120,
            radius: 7,
            height: 40,
            onPressed: () {
              Get.back();
            },
            text: 'No',
          ),
        ],
      );
    },
  );
}
