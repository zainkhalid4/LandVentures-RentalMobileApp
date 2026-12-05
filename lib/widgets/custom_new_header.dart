import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';

class CustomNewHeader extends StatelessWidget {
  const CustomNewHeader({
    Key? key,
    required this.text,
    this.isBackArrow = false,
  }) : super(key: key);

  final String text;
  final bool isBackArrow;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 125,
      width: Get.width,
      decoration: const BoxDecoration(
        color: AppColors.darkBlue,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(25),
          bottomLeft: Radius.circular(25),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                isBackArrow == true
                    ? CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.white,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5.0),
                          child: IconButton(
                            onPressed: () {
                            Navigator.pop(context);                            },
                            icon: const Icon(
                              Icons.arrow_back_ios,
                              size: 20,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      )
                    : const CircleAvatar(
                        backgroundColor: Colors.transparent,
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.transparent,
                          size: 16,
                        ),
                      ),
                Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                isBackArrow == true
                    ? CircleAvatar(
                        radius: 25,
                        backgroundColor: AppColors.darkBlue,
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.arrow_back_ios,
                            size: 20,
                            color: AppColors.darkBlue,
                          ),
                        ),
                      )
                    : const CircleAvatar(
                        backgroundColor: Colors.transparent,
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.transparent,
                          size: 16,
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
