import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({Key? key, this.isBackArrow = false}) : super(key: key);

  final bool isBackArrow;

  @override
  Widget build(BuildContext context) {
    return isBackArrow == true
        ? Stack(
            children: [
              Image.asset(
                'assets/images/header_image.png',
                height: /*110*/ Get.height * 0.25,
                fit: BoxFit.contain,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: AppColors.darkBlue,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 7.0),
                        child: IconButton(
                          onPressed: () {
                            Get.back();
                          },
                          icon: const Icon(
                            Icons.arrow_back_ios,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Image.asset(
                      'assets/images/logo_copy.png',
                      height: 40,
                      color: AppColors.darkBlue,
                    ),
                  ],
                ),
              ),
            ],
          )
        : Image.asset(
            'assets/images/header_image.png',
          );
  }
}
