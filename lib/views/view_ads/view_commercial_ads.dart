// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:landabout/constants/colors.dart';
// import 'package:landabout/views/view_ads/view_ads_controller/view_ads_controller.dart';
// import 'package:landabout/widgets/custom_new_header.dart';
//
// import 'view_ads_widget/view_ads_widget.dart';
//
// class ViewCommercialAds extends StatelessWidget {
//   final viewCommercialAdsController = Get.put(ViewAdsController());
//
//   ViewCommercialAds({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.lightGrey,
//       body: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const CustomNewHeader(text: 'View Ads'),
//           const SizedBox(height: 20),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: 100,
//                     height: 45,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(color: AppColors.grey),
//                       color: AppColors.white,
//                     ),
//                     child: const Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text('Filter'),
//                         SizedBox(width: 25),
//                         Icon(Icons.keyboard_arrow_down)
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Expanded(
//                     child: ListView.builder(
//                       padding: EdgeInsets.zero,
//                       itemCount:
//                           viewCommercialAdsController.commercialList.length,
//                       itemBuilder: (context, index) {
//                         return ViewAdsWidget(
//                           images: viewCommercialAdsController
//                               .commercialList[index].images,
//                           areaSize: viewCommercialAdsController
//                               .commercialList[index].areaSize,
//                           rentText: viewCommercialAdsController
//                               .commercialList[index].rentText,
//                           locationText: viewCommercialAdsController
//                               .commercialList[index].locationText,
//                           priceRange: viewCommercialAdsController
//                               .commercialList[index].priceRange,
//                           rooms: viewCommercialAdsController
//                               .commercialList[index].rooms,
//                           bath: viewCommercialAdsController
//                               .commercialList[index].bath,
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
