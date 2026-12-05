import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/main.dart';
import 'package:landabout/utils/call_function.dart';
import 'package:landabout/utils/whatsapp_function.dart';
import 'package:landabout/widgets/custom_buttons.dart';

import '../../../utils/new_dialoge.dart';

class ViewAdsWidget extends StatelessWidget {
  final List images;
  final String priceRange;
  final String locationText;
  final String rentText;
  final String rooms;
  final int index;
  final String docId;
  final DocumentSnapshot? doc;

  final String bath;
  final String landSize;
  final String landScaleType;
  bool showIcon;

  ViewAdsWidget({
    Key? key,
   this.doc,
    required this.landScaleType,
    required this.docId,
    required this.index,
    required this.images,
    required this.priceRange,
    required this.locationText,
    required this.rentText,
    required this.rooms,
    required this.bath,
    required this.landSize,
    this.showIcon = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.darkBlue,
        ),
        borderRadius: BorderRadius.circular(10),
        color: AppColors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ImageSlideshow(
            width: Get.width * 0.35,
            // height: 170,
            initialPage: 0,
            indicatorColor: Colors.blue,
            indicatorBackgroundColor: Colors.grey,
            children: List.generate(
              images.length,
              (index) => ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
                child: Image.network(
                  images[index].toString(),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0, top: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        priceRange,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      doc!['ownerId'] == auth.currentUser!.uid
                          ? GestureDetector(
                              onTap: () {
                                customDialog(
                                  'Delete Ad',
                                  'Are you want to delete ad?',
                                  () {
                                    FirebaseFirestore.instance
                                        .collection('Properties')
                                        .doc(docId)
                                        .delete();
                                    Get.back();
                                  },
                                );
                              },
                              child: Icon(
                                Icons.more_vert,
                                size: 26,
                                color: Colors.red,
                              ),
                            )
                          : SizedBox(),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    locationText,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rentText,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.bed,
                        size: 20,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        rooms,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Icon(
                        Icons.bathtub_outlined,
                        size: 17,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        bath,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: AppColors.darkBlue),
                        ),
                        child: const Icon(
                          Icons.open_in_full,
                          size: 12,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "$landSize $landScaleType",
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomButtons(
                        minWidth: 50,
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
                        minWidth: 90,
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
                      ),
                      const SizedBox(width: 5),
                      StreamBuilder(
                          stream: FirebaseFirestore.instance
                              .collection('Favorites')
                              .where("userId", isEqualTo: auth.currentUser!.uid)
                              .where("propertyId", isEqualTo: docId)
                              .snapshots(),
                          builder: (context, favSnapshot) {
                            if (favSnapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Icon(
                                Icons.favorite_border,
                                size: 26,
                              );
                            }
                            return IconButton(
                              onPressed: () {
                                if (favSnapshot.data!.size != 0) {


                                  FirebaseFirestore.instance
                                      .collection('Favorites')
                                      .where('propertyId', isEqualTo: docId)
                                      .where('userId',
                                          isEqualTo: auth.currentUser!.uid)
                                      .get()
                                      .then((value) {
                                    FirebaseFirestore.instance
                                        .collection('Favorites')
                                        .doc(value.docs[0].id)
                                        .delete();
                                  });
                                }

                                else {
                                  FirebaseFirestore.instance
                                      .collection('Favorites')
                                      .add({
                                    "userId": auth.currentUser!.uid,
                                    "propertyId": docId,
                                  });
                                }
                              },
                              icon: favSnapshot.data!.size == 0
                                  ? const Icon(
                                      Icons.favorite_border,
                                      size: 26,
                                    )
                                  : const Icon(
                                      Icons.favorite,
                                      color: Colors.red,
                                      size: 26,
                                    ),
                            );
                          })
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
