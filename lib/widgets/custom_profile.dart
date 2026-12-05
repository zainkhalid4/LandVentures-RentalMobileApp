import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';

class CustomProfileWidget extends StatelessWidget {
  // final String iconPath;
  final String text;
  IconData? icon;
  final void Function()? onTap;

  CustomProfileWidget({
    super.key,
    // required this.iconPath,
    required this.text,
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        const SizedBox(height: 15),
        GestureDetector(
          onTap: onTap,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.only(
                  left: 14, top: 13, bottom: 13, right: 26),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(icon,color: AppColors.darkBlue,),
                  /*ImageIcon(
                    AssetImage(iconPath),
                    size: 24,
                    color: Colors.orange,
                  )*/
                  const SizedBox(
                    width: 16,
                  ),
                  Text(
                    text,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.arrow_forward_ios_outlined,
                    size: 20,
                    color: AppColors.darkBlue,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
