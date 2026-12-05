import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/find_rentals/find_rentals.dart';
import 'package:landabout/views/view_ads/view_ads_widget/view_ads_widget.dart';
import 'package:landabout/widgets/custom_new_header.dart';
import 'package:landabout/widgets/custom_tab_button.dart';
import 'browse_property_controller/browse_property_controller.dart';

class BrowseProperty extends StatelessWidget {
  final filterPageController = Get.put(BrowsePropertyController());

  BrowseProperty({Key? key}) : super(key: key);
  var isSelected = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: Column(
        children: [
          const CustomNewHeader(
            text: 'Find Rentals',
            isBackArrow: true,
          ),
          Expanded(
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  "Let's Get Started",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  "Find the best property you will love",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Obx(
                    () => Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomTabButton(
                          text: 'Residential',
                          color: filterPageController.isSelected.value == 0
                              ? AppColors.darkBlue
                              : AppColors.white,
                          textColor:
                              filterPageController.isSelected.value == 0
                                  ? AppColors.white
                                  : Colors.blueGrey,
                          onTap: () {
                            filterPageController.isSelected.value = 0;
                          },
                        ),
                        CustomTabButton(
                          color: filterPageController.isSelected.value == 0
                              ? AppColors.white
                              : AppColors.darkBlue,
                          text: 'Commercial',
                          textColor:
                              filterPageController.isSelected.value == 0
                                  ? Colors.blueGrey
                                  : Colors.white,
                          onTap: () {
                            filterPageController.isSelected.value = 1;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Obx(
                    () => filterPageController.isSelected.value == 0
                        ? StreamBuilder(
                            stream: FirebaseFirestore.instance
                                .collection("Properties")
                                .snapshots(),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const SizedBox();
                              }
                              if (!snapshot.hasData) {
                                return const Text("No ads to view");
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
                                  return snapshot.data!.docs[index]['adType'] ==
                                          'residential'
                                      ? GestureDetector(
                                          onTap: () {
                                            Get.to(() => ViewRentalsDetails(
                                                  documentSnapshot: snapshot
                                                      .data!.docs[index],
                                                ));
                                          },
                                          child: ViewAdsWidget(
                                            doc:   snapshot.data!.docs[index],
                                            index: index,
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
                                                snapshot.data!.docs[index]
                                                    ['price'].toString(),
                                            rooms: snapshot.data!.docs[index]
                                                ['bedrooms'],
                                            bath: snapshot.data!.docs[index]
                                                ['baths'],
                                          ),
                                        )
                                      : SizedBox();
                                },
                              );
                            },
                          )
                        : StreamBuilder(
                            stream: FirebaseFirestore.instance
                                .collection("Properties")
                                .snapshots(),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const SizedBox();
                              }
                              if (!snapshot.hasData) {
                                return const Text("No ads to view");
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
                                  return snapshot.data!.docs[index]['adType'] ==
                                          'commercial'
                                      ? GestureDetector(
                                          onTap: () {
                                            Get.to(() => ViewRentalsDetails(
                                                  documentSnapshot: snapshot
                                                      .data!.docs[index],
                                                ));
                                          },
                                          child: ViewAdsWidget(
                                            index: index,
                                            doc:   snapshot.data!.docs[index],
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
                                                snapshot.data!.docs[index]
                                                    ['price'].toString(),
                                            rooms: snapshot.data!.docs[index]
                                                ['bedrooms'],
                                            bath: snapshot.data!.docs[index]
                                                ['baths'],
                                          ),
                                        )
                                      : SizedBox();
                                },
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
