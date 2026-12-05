import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import '../../utils/call_function.dart';
import '../../utils/whatsapp_function.dart';

class ViewRentalsDetails extends StatelessWidget {
  const ViewRentalsDetails({
    super.key,
    required this.documentSnapshot,
  });
  final DocumentSnapshot documentSnapshot;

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
                documentSnapshot['images'].length,
                (index) => Image.network(
                  documentSnapshot['images'][index].toString() as String,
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
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            const TextSpan(
                              text: 'RS ',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: documentSnapshot['price'].toString(),
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const TextSpan(
                              text: ' PKR ',
                              style: TextStyle(
                                fontSize: 20,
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
                        "${documentSnapshot['propertyType']} for Rent",
                        style: const TextStyle(
                            color: AppColors.blueBackground,
                            fontWeight: FontWeight.w400),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "${documentSnapshot['area']} ${documentSnapshot['city']}",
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
                                "${documentSnapshot['landSize']} ${documentSnapshot['landScaleType']}",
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
                                '${documentSnapshot['bedrooms']} Beds',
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
                                '${documentSnapshot['baths']} Baths',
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
                        '${documentSnapshot['landSize']} ${documentSnapshot['landScaleType']} for ${documentSnapshot['price']} PKR in ${documentSnapshot['area']} ${documentSnapshot['city']}',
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
                        documentSnapshot['desc'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.grey,
                        ),
                        maxLines: null,
                      ),
                      // const Spacer(),
                      // Center(
                      //   child: CustomButtons(onPressed: (){
                      //     Get.offAll(OwnerBottomNavigationBar());
                      //   }, text: "Thanks for uploading the Ad"),
                      // ),
                      const SizedBox(
                        height: 20,
                      ),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButtons(
                      minWidth: 100,
                      height: 30,
                      showIconButton: true,
                      widget: Image.asset(
                        'assets/images/sms.png',
                        color: AppColors.white,
                        height: 17,
                        width: 17,
                        fit: BoxFit.fill,
                      ),
                      radius: 5,
                      onPressed: () {
                        sendSmsMessage();
                      },
                    ),
                    const SizedBox(width: 5),

                    CustomButtons(
                      minWidth: 100,
                      height: 30,
                      showIconButton: true,
                      widget: Image.asset(
                        'assets/images/whatsapp.png',
                        color: AppColors.white,
                        height: 17,
                        width: 17,
                        fit: BoxFit.fill,
                      ),
                      radius: 5,
                      onPressed: () {
                        whatsappMessage();
                      },
                    ),
                    const SizedBox(width: 5),
                    CustomButtons(
                      height: 30,
                      minWidth: 100,
                      showIconButton: true,
                      widget: const Icon(
                        Icons.call,
                        size: 17,
                        color: Colors.white,
                      ),
                      radius: 5,
                      onPressed: () {
                        callNumber();
                      },
                      text: 'Call',
                    ),]),
              )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
