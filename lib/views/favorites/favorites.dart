import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/main.dart';
import 'package:landabout/views/view_ads/view_ads_widget/view_ads_widget.dart';
import 'package:landabout/widgets/custom_new_header.dart';

class Favorites extends StatelessWidget {
  const Favorites({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CustomNewHeader(
            text: 'My Favorites',
            isBackArrow: false,
          ),
          const SizedBox(height: 10),
          Expanded(
            child: StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection('Favorites')
                  .where('userId', isEqualTo: auth.currentUser!.uid)
                  .snapshots(),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snap.hasData || snap.data!.docs.isEmpty) {
                  return const Center(child: Text("No Favorites"));
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                  shrinkWrap: true,
                  itemCount: snap.data!.docs.length,
                  itemBuilder: (context, index) {
                    return StreamBuilder(
                      stream: FirebaseFirestore.instance
                          .collection('Properties')
                          .doc(snap.data!.docs[index]['propertyId'])
                          .snapshots(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const SizedBox();
                        }
                        if (!snapshot.hasData || !snapshot.data!.exists) {
                          return const Text("");
                        }
                        var propertyData = snapshot.data!;
                        return ViewAdsWidget(
                          doc: propertyData,
                          index: index,
                          docId: propertyData.id,
                          landScaleType: propertyData['landScaleType'],
                          images: propertyData['images'],
                          landSize: propertyData['landSize'],
                          rentText: "${propertyData['propertyType']} for Rent",
                          locationText: "${propertyData['area']} ${propertyData['city']}",
                          priceRange: 'PKR ${propertyData['price']}',
                          rooms: propertyData['bedrooms'],
                          bath: propertyData['baths'],
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
