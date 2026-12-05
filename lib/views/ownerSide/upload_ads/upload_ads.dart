import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/ownerSide/upload_ads/residential/residential.dart';
import 'package:landabout/widgets/custom_header.dart';

import 'commercial/commercial.dart';

class UploadAds extends StatelessWidget {
  const UploadAds({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const CustomHeader(isBackArrow: true),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        'Whats kind of property do you have?',
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: AppColors.seaBlue),
                      ),
                    ),
                    Expanded(
                      child: DefaultTabController(
                          length: 2,
                          child: Column(
                            children: [
                              SizedBox(
                                width: Get.width,
                                child: const TabBar(
                                  indicatorSize: TabBarIndicatorSize.label,
                                  indicatorColor: AppColors.seaBlue,
                                  unselectedLabelColor: AppColors.grey,
                                  labelColor: AppColors.seaBlue,
                                  padding: EdgeInsets.symmetric(vertical: 15),
                                  indicatorPadding:
                                      EdgeInsets.symmetric(vertical: 15),
                                  labelPadding:
                                      EdgeInsets.symmetric(vertical: 15),
                                  tabs: [
                                    Text(
                                      'Residential',
                                      style: TextStyle(
                                          // color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15),
                                    ),
                                    Text(
                                      'Commercial',
                                      style: TextStyle(
                                          // color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: SizedBox(
                                  height: Get.height,
                                  // color: AppColors.white,
                                  child: TabBarView(
                                    //physics: const NeverScrollableScrollPhysics(),
                                    children: [
                                      ResidentialArea(),
                                      CommercialArea()
                                      // CompanyContact(),
                                      // CompanyReview(),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
