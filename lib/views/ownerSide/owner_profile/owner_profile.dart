import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/main.dart';
import 'package:landabout/views/authentication/login/login.dart';
import 'package:landabout/views/favorites/favorites.dart';
import 'package:landabout/views/ownerSide/myProperties/myProperties.dart';
import 'package:landabout/views/ownerSide/owner_profile/controller.dart';
import 'package:landabout/views/ownerSide/privacy_policy/privacy_policy.dart';
import 'package:landabout/views/ownerSide/update_profile/update_profile.dart';
import 'package:landabout/views/ownerSide/upload_ads/upload_ads.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_new_header.dart';
import 'package:landabout/widgets/custom_profile.dart';
import 'package:share_plus/share_plus.dart';

class OwnerProfile extends StatelessWidget {
  final ownerProfileController = Get.put(OwnerProfileController());

  OwnerProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13.5), // Adjusted padding
          child: Column(
            children: [
              const CustomNewHeader(
                text: 'Profile',
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
              Align(
                alignment: Alignment.center,
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Obx(
                          () => CircleAvatar(
                          radius: 50,
                          backgroundImage: ownerProfileController
                              .imagePath.isNotEmpty
                              ? FileImage(File(ownerProfileController
                              .imagePath
                              .toString()))
                              : ownerProfileController.imageUrl.isEmpty
                              ? const AssetImage(
                              'assets/images/saif.jpg')
                              : NetworkImage(ownerProfileController
                              .imageUrl.value) as ImageProvider),
                    ),
                    CircleAvatar(
                      backgroundColor: AppColors.darkBlue,
                      radius: 15,
                      child: IconButton(
                        onPressed: () async {
                          await ownerProfileController.getImage();
                        },
                        icon: const Icon(
                          Icons.camera_alt,
                          color: AppColors.white,
                          size: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              CustomProfileWidget(
                icon: Icons.settings_outlined,
                text: 'Manage Profile',
                onTap: () {
                  Get.to(() => OwnerUpdateProfile());
                },
              ),
              CustomProfileWidget(
                icon: Icons.favorite_border_outlined,
                text: 'My Favourites',
                onTap: () {
                  Get.to(() => Favorites());
                },
              ),
              CustomProfileWidget(
                onTap: () {
                  Get.to(MyProperties());
                },
                icon: Icons.home_outlined,
                text: 'My Properties',
              ),
              CustomProfileWidget(
                icon: Icons.person_2_outlined,
                text: 'Invite Friends',
                onTap: () async {
                  final box = context.findRenderObject() as RenderBox?;

                  await Share.share(
                    'Land Ventures Rental App',
                    sharePositionOrigin:
                    box!.localToGlobal(Offset.zero) & box.size,
                  );
                },
              ),
              CustomProfileWidget(
                icon: Icons.file_copy_outlined,
                text: 'Terms And Policy',
                onTap: () {
                  Get.to(() => const OwnerPrivacyPolicy());
                },
              ),
              CustomProfileWidget(
                onTap: () {
                  Get.to(const UploadAds());
                },
                icon: Icons.real_estate_agent_outlined,
                text: 'Post an Add',
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.05),
              SizedBox(
                height: 35,
                width: 150,
                child: CustomButtons(
                  radius: 7,
                  onPressed: () {
                    FirebaseAuth.instance
                        .signOut()
                        .then((value) => Get.offAll(LoginScreen()));
                  },
                  text: 'Logout',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
