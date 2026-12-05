import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/find_rentals/find_rentals.dart';
import 'package:landabout/views/view_ads/view_ads_widget/view_ads_widget.dart';
import 'package:landabout/widgets/custom_new_header.dart';

class MyProperties extends StatelessWidget {
   MyProperties({Key? key}) : super(key: key);
var isSelected=0.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CustomNewHeader(
            text: 'My Ads',
            isBackArrow: true,
          ),
          const SizedBox(height: 10),
          // Expanded(
          //   child: StreamBuilder(
          //     stream: FirebaseFirestore.instance
          //         .collection("Properties")
          //         .snapshots(),
          //     builder: (context, snapshot) {
          //       if (snapshot.connectionState == ConnectionState.waiting) {
          //         return const SizedBox();
          //       }
          //       if (!snapshot.hasData) {
          //         return const Text("No ads to view");
          //       }
          //       var data = snapshot.requireData;
          //       return ListView.builder(
          //         padding:
          //             const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          //         shrinkWrap: true,
          //         itemCount: data.size,
          //         itemBuilder: (context, index) {
          //           debugPrint(snapshot.data!.docs.length.toString());
          //           return ViewAdsWidget(
          //             index: index,
          //             doc: snapshot.data!.docs[index],
          //             docId: snapshot.data!.docs[index].id,
          //             landScaleType: snapshot.data!.docs[index]
          //                 ['landScaleType'],
          //             images: snapshot.data!.docs[index]['images'],
          //             landSize: snapshot.data!.docs[index]['landSize'],
          //             rentText: snapshot.data!.docs[index]['propertyType'] +
          //                 " for Rent",
          //             locationText: snapshot.data!.docs[index]['area'] +
          //                 " " +
          //                 snapshot.data!.docs[index]['city'],
          //             priceRange: 'PKR ' +
          //                 snapshot.data!.docs[index]['price'].toString(),
          //             rooms: snapshot.data!.docs[index]['bedrooms'],
          //             bath: snapshot.data!.docs[index]['baths'],
          //           );
          //         },
          //       );
          //     },
          //   ),
          // ),
          Expanded(
            child: Obx(
                  () => isSelected.value == 0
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
                    return const Text("No favourites properties you have");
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
    );
  }
}
