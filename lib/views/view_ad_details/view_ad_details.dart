import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/ownerSide/bottom_nav_bar/owner_bottom_nav_bar.dart';
import 'package:landabout/views/ownerSide/upload_ads/residential/residential_controller/residential_controller.dart';
import 'package:landabout/widgets/custom_buttons.dart';

class ViewAddDetails extends StatelessWidget {
  ViewAddDetails({
    super.key,
  });

  final residentialController = Get.put(ResidentialController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ImageSlideshow(
              height: MediaQuery.of(context).size.height * 0.36,
              width: MediaQuery.of(context).size.width,
              initialPage: 0,
              isLoop: true,
              indicatorColor: Colors.blue,
              indicatorBackgroundColor: Colors.grey,
              children: List.generate(
                residentialController.imageFileList.length,
                (index) => Image.file(
                  (File(
                    residentialController.imageFileList[index].path,
                  )),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Positioned(
              top: Get.height * 0.35,
              left: 0,
              right: 0,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.65,
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                ),
                child: ListView(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true, padding: EdgeInsets.zero,
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(
                            text: 'PKR ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextSpan(
                            text: residentialController.priceController.text,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    const Divider(
                      color: AppColors.lightGrey,
                      thickness: 2,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      "${residentialController.propertyType.value} for Rent",
                      style: const TextStyle(
                          color: AppColors.blueBackground,
                          fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "${residentialController.areaController.text} ${residentialController.cityController.text}",
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Wrap(
                      alignment: WrapAlignment.start,
                      spacing: 40,
                      runSpacing: 16,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.green,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.area_chart_rounded,
                                color: AppColors.grey,
                                size: 14,
                              ),
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            Text(
                              "${residentialController.sizeController.value.text} ${residentialController.sizeSelectController.text}",
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.green,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.bed,
                                color: AppColors.grey,
                                size: 14,
                              ),
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            Text(
                              '${residentialController.rooms.value} Beds',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.green,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.bathtub_rounded,
                                color: AppColors.grey,
                                size: 14,
                              ),
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            Text(
                              '${residentialController.bath} Baths',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    const Divider(
                      color: AppColors.lightGrey,
                      thickness: 2,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      '${residentialController.sizeController.value.text} ${residentialController.sizeSelectController.text} for ${residentialController.priceController.text} PKR in ${residentialController.areaController.text} ${residentialController.cityController.text}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: null,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      residentialController.descriptionController.text,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey,
                      ),
                      maxLines: null,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    // const Spacer(),
                    Center(
                      child: CustomButtons(
                          onPressed: () {
                            Get.offAll(OwnerBottomNavigationBar());
                          },
                          text: "Thanks for uploading the Ad"),
                    ),
                    const SizedBox(
                      height: 10,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
