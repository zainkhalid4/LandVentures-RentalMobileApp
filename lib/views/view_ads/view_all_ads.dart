import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/main.dart';
import 'package:landabout/views/clientSide/client_bottom_nav_bar/client_bottom_nav_bar.dart';
import 'package:landabout/views/clientSide/client_bottom_nav_bar/client_bottom_nav_bar_controller/client_bottom_nav_bar_controller.dart';
import 'package:landabout/views/find_rentals/find_rentals.dart';
import 'package:landabout/views/ownerSide/bottom_nav_bar/owner_bottom_nav_bar.dart';
import 'package:landabout/views/ownerSide/bottom_nav_bar/owner_bottom_nav_bar_controller.dart';
import 'package:landabout/views/view_ad_details/view_ad_details.dart';
import 'package:landabout/views/view_ads/view_ads_controller/view_ads_controller.dart';
import 'package:landabout/views/view_ads/view_ads_widget/action_chip_widget.dart';
import 'package:landabout/views/view_ads/view_ads_widget/view_ads_widget.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_new_header.dart';
import 'package:landabout/widgets/custom_text_field.dart';

import '../ownerSide/upload_ads/residential/residential_controller/residential_controller.dart';

class ViewAllAds extends StatelessWidget {
  ViewAllAds({Key? key}) : super(key: key);
  final viewAdsController = Get.put(ViewAdsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
         Row(
           children: [

             const CustomNewHeader(text: 'All Ads'),
           ],
         ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 108,
                margin: const EdgeInsets.only(left: 10),
                // alignment: Alignment.centerLeft,
                child: CustomButtons(
                  backgroundColor: AppColors.white,
                  suffixWidget: const Icon(Icons.keyboard_arrow_down),
                  isBorder: true,
                  textColor: Colors.black,
                  showIconButton: true,
                  height: 35,
                  radius: 7,
                  onPressed: () {
                    Get.bottomSheet(
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 15,
                        ),
                        // height: 500,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Align(
                                alignment: Alignment.center,
                                child: Text(
                                  'Filters',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Property Type',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                ),
                              ),
                              Obx(
                                () => Wrap(
                                  spacing: 4,
                                  runSpacing: 4,
                                  children: List.generate(
                                      viewAdsController.propertyType.length,
                                      (index) => CustomActionChip(
                                          onPressed: () {
                                            viewAdsController
                                                    .propertyTypeVal.value =
                                                viewAdsController
                                                    .propertyType[index];
                                           // Navigator.pop(context);
                                          },
                                          buttonColor: viewAdsController
                                                      .propertyTypeVal ==
                                                  viewAdsController
                                                      .propertyType[index]
                                              ? AppColors.blueBackground
                                              : AppColors.grey,
                                          labelText: viewAdsController
                                              .propertyType[index])),
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Price',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Flexible(
                                    child: CustomTextField(
                                      textEditingController: viewAdsController
                                          .startPriceController,
                                      hintText: '0',
                                      keyboardType: TextInputType.number,
                                      fillColor: AppColors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),
                              Center(
                                child: CustomButtons(
                                  minWidth: 150,
                                  height: 47,
                                  onPressed: () {
                                    viewAdsController.isFilterApplied.value =
                                        true;

                                    FirebaseFirestore.instance
                                        .collection('Users')
                                        .doc(auth.currentUser!.uid)
                                        .snapshots()
                                        .listen((event) {
                                      if (event['userType'] == 'Owner') {
                                        Get.put(OwnerBottomNavigationBarController())
                                            .ownerNavIndex
                                            .value = 1;
                                        Get.offAll(OwnerBottomNavigationBar());
                                      } else {
                                        Get.put(ClientBottomNavigationBarController())
                                            .clientNavIndex
                                            .value = 1;
                                        Get.offAll(ClientBottomNavigationBar());
                                      }
                                    });
                                  },
                                  text: 'Show Ads',
                                ),
                              ),
                              const SizedBox(height: 15),
                            ],
                          ),
                        ),
                      ),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(15),
                          topLeft: Radius.circular(15),
                        ),
                      ),
                      clipBehavior: Clip.none,
                      backgroundColor: AppColors.lightGrey,
                    );
                  },
                  text: 'Filter',
                ),
              ),
            ],
          ),
          Expanded(
              child:

                  /// Showing the latest uploaded Ad
                  Obx(() => viewAdsController.isFilterApplied.value == false
                      ? StreamBuilder(
                          stream: FirebaseFirestore.instance
                              .collection("Properties")
                              .snapshots(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const SizedBox();
                            }
                            if (!snapshot.hasData || snapshot.data!.size == 0) {
                              return const Center(
                                child: Text(
                                  "No ads to view",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 20,
                                  ),
                                ),
                              );
                            }
                            var data = snapshot.requireData;
                            return ListView.builder(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 15),
                              shrinkWrap: true,
                              itemCount: data.size,
                              itemBuilder: (context, index) {
                                debugPrint(
                                    snapshot.data!.docs.length.toString());
                                return GestureDetector(
                                  onTap: () {
                                    Get.to(() => ViewRentalsDetails(
                                          documentSnapshot:
                                              snapshot.data!.docs[index],
                                        ));
                                  },
                                  child: ViewAdsWidget(
                                    index: index,
                                    doc: snapshot.data!.docs[index],
                                    docId: snapshot.data!.docs[index].id,
                                    landScaleType: snapshot.data!.docs[index]
                                        ['landScaleType'],
                                    images: snapshot.data!.docs[index]
                                        ['images'],
                                    landSize: snapshot.data!.docs[index]
                                        ['landSize'],
                                    rentText: snapshot.data!.docs[index]
                                            ['propertyType'] +
                                        " for Rent",
                                    locationText: snapshot.data!.docs[index]
                                            ['area'] +
                                        " " +
                                        snapshot.data!.docs[index]['city'],
                                    priceRange: 'PKR ' +
                                        snapshot.data!.docs[index]['price']
                                            .toString(),
                                    rooms: snapshot.data!.docs[index]
                                        ['bedrooms'],
                                    bath: snapshot.data!.docs[index]['baths'],
                                  ),
                                );
                              },
                            );
                          },
                        )
                      : viewAdsController.propertyTypeVal.value != '' &&
                              viewAdsController.endPriceController.value.text
                                  .toString()
                                  .isEmpty
                          ? StreamBuilder(
                              stream: FirebaseFirestore.instance
                                  .collection("Properties")
                                  .where('propertyType',
                                      isEqualTo: viewAdsController
                                          .propertyTypeVal.value)
                                  .snapshots(),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const SizedBox();
                                }
                                if (!snapshot.hasData ||
                                    snapshot.data!.size == 0) {
                                  return const Center(
                                    child: Text(
                                      "No ads to view",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 20,
                                      ),
                                    ),
                                  );
                                }
                                var data = snapshot.requireData;
                                return ListView.builder(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 15),
                                  shrinkWrap: true,
                                  itemCount: data.size,
                                  itemBuilder: (context, index) {
                                    debugPrint(
                                        snapshot.data!.docs.length.toString());
                                    return GestureDetector(
                                      onTap: () {
                                        Get.to(() => ViewRentalsDetails(
                                              documentSnapshot:
                                                  snapshot.data!.docs[index],
                                            ));
                                      },
                                      child: ViewAdsWidget(
                                        doc: snapshot.data!.docs[index],
                                        index: index,
                                        docId: snapshot.data!.docs[index].id,
                                        landScaleType: snapshot
                                            .data!.docs[index]['landScaleType'],
                                        images: snapshot.data!.docs[index]
                                            ['images'],
                                        landSize: snapshot.data!.docs[index]
                                            ['landSize'],
                                        rentText: snapshot.data!.docs[index]
                                                ['propertyType'] +
                                            " for Rent",
                                        locationText: snapshot.data!.docs[index]
                                                ['area'] +
                                            " " +
                                            snapshot.data!.docs[index]['city'],
                                        priceRange: 'PKR ' +
                                            snapshot.data!.docs[index]['price']
                                                .toString(),
                                        rooms: snapshot.data!.docs[index]
                                            ['bedrooms'],
                                        bath: snapshot.data!.docs[index]
                                            ['baths'],
                                      ),
                                    );
                                  },
                                );
                              },
                            )
                          : viewAdsController.endPriceController.value.text
                                      .isNotEmpty &&
                                  viewAdsController.propertyTypeVal.value == ''
                              ? StreamBuilder(
                                  stream: FirebaseFirestore.instance
                                      .collection("Properties")
                                      .where('price',
                                          isLessThan: int.parse(
                                              viewAdsController
                                                  .endPriceController.value.text
                                                  .toString()
                                                  .trim()))
                                      .snapshots(),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting) {
                                      return const SizedBox();
                                    }
                                    if (!snapshot.hasData ||
                                        snapshot.data!.size == 0) {
                                      return const Center(
                                        child: Text(
                                          "No ads to view",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 20,
                                          ),
                                        ),
                                      );
                                    }
                                    var data = snapshot.requireData;
                                    return ListView.builder(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 15),
                                      shrinkWrap: true,
                                      itemCount: data.size,
                                      itemBuilder: (context, index) {
                                        debugPrint(snapshot.data!.docs.length
                                            .toString());
                                        return GestureDetector(
                                          onTap: () {
                                            Get.to(() => ViewRentalsDetails(
                                                  documentSnapshot: snapshot
                                                      .data!.docs[index],
                                                ));
                                          },
                                          child: ViewAdsWidget(
                                            index: index,
                                            doc: snapshot.data!.docs[index],
                                            docId:
                                                snapshot.data!.docs[index].id,
                                            landScaleType: snapshot.data!
                                                .docs[index]['landScaleType'],
                                            images: snapshot.data!.docs[index]
                                                ['images'],
                                            landSize: snapshot.data!.docs[index]
                                                ['landSize'],
                                            rentText: snapshot.data!.docs[index]
                                                    ['propertyType'] +
                                                " for Rent",
                                            locationText: snapshot
                                                    .data!.docs[index]['area'] +
                                                " " +
                                                snapshot.data!.docs[index]
                                                    ['city'],
                                            priceRange: 'PKR ' +
                                                snapshot
                                                    .data!.docs[index]['price']
                                                    .toString(),
                                            rooms: snapshot.data!.docs[index]
                                                ['bedrooms'],
                                            bath: snapshot.data!.docs[index]
                                                ['baths'],
                                          ),
                                        );
                                      },
                                    );
                                  },
                                )
                              : viewAdsController.endPriceController.value.text
                                          .toString()
                                          .isNotEmpty &&
                                      viewAdsController.propertyTypeVal.value !=
                                          ''
                                  ? StreamBuilder(
                                      stream: FirebaseFirestore.instance
                                          .collection("Properties")
                                          .where('propertyType',
                                              isEqualTo: viewAdsController
                                                  .propertyTypeVal.value
                                                  .toString())
                                          .where('price',
                                              isLessThan: int.parse(
                                                  viewAdsController
                                                      .endPriceController
                                                      .value
                                                      .text
                                                      .toString()
                                                      .trim()))
                                          .snapshots(),
                                      builder: (context, snapshot) {
                                        if (snapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return const SizedBox();
                                        }
                                        if (!snapshot.hasData ||
                                            snapshot.data!.size == 0) {
                                          return const Center(
                                            child: Text(
                                              "No ads to view",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 20,
                                              ),
                                            ),
                                          );
                                        }
                                        var data = snapshot.requireData;
                                        return ListView.builder(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 15),
                                          shrinkWrap: true,
                                          itemCount: data.size,
                                          itemBuilder: (context, index) {
                                            debugPrint(snapshot
                                                .data!.docs.length
                                                .toString());
                                            return GestureDetector(
                                              onTap: () {
                                                Get.to(() => ViewRentalsDetails(
                                                      documentSnapshot: snapshot
                                                          .data!.docs[index],
                                                    ));
                                              },
                                              child: ViewAdsWidget(
                                                doc: snapshot.data!.docs[index],
                                                index: index,
                                                docId: snapshot
                                                    .data!.docs[index].id,
                                                landScaleType:
                                                    snapshot.data!.docs[index]
                                                        ['landScaleType'],
                                                images: snapshot.data!
                                                    .docs[index]['images'],
                                                landSize: snapshot.data!
                                                    .docs[index]['landSize'],
                                                rentText:
                                                    snapshot.data!.docs[index]
                                                            ['propertyType'] +
                                                        " for Rent",
                                                locationText: snapshot.data!
                                                        .docs[index]['area'] +
                                                    " " +
                                                    snapshot.data!.docs[index]
                                                        ['city'],
                                                priceRange: 'PKR ' +
                                                    snapshot.data!
                                                        .docs[index]['price']
                                                        .toString(),
                                                rooms: snapshot.data!
                                                    .docs[index]['bedrooms'],
                                                bath: snapshot.data!.docs[index]
                                                    ['baths'],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    )
                                  : SizedBox())),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
