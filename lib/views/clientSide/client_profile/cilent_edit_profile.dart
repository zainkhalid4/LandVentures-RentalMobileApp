import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/authentication/login/login.dart';
import 'package:landabout/views/clientSide/client_privacy_policy/client_privacy_policy.dart';
import 'package:landabout/views/clientSide/client_profile/edit_profile_controller/edit_profile_controller.dart';
import 'package:landabout/views/clientSide/client_update_profile/client_update_profile.dart';
import 'package:landabout/views/favorites/favorites.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_new_header.dart';
import 'package:landabout/widgets/custom_profile.dart';
import 'package:share_plus/share_plus.dart';

class ClientEditProfile extends StatelessWidget {
  final clientProfileController = Get.put(ClientProfileController());

  ClientEditProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: Column(
        children: [
          const CustomNewHeader(
            text: 'Profile',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 30),
                Align(
                  alignment: Alignment.center,
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Obx(
                            () => CircleAvatar(
                          radius: 50,
                          backgroundImage:
                          clientProfileController.imagePath.isNotEmpty
                              ? FileImage(
                            File(
                              clientProfileController.imagePath
                                  .toString(),
                            ),
                          )
                              : AssetImage('assets/images/saif.jpg')
                          as ImageProvider,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: CircleAvatar(
                          backgroundColor: AppColors.darkBlue,
                          radius: 15,
                          child: IconButton(
                            onPressed: () async {
                              await clientProfileController.getImage();
                            },
                            icon: const Icon(
                              Icons.camera_alt,
                              color: AppColors.white,
                              size: 15,
                            ),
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
                    Get.to(() => ClientUpdateProfile());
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
                    Get.to(() => const ClientPrivacyPolicy());
                  },
                ),
                const SizedBox(height: 50),
                SizedBox(
                  height: 35,
                  width: 150,
                  child: CustomButtons(
                    radius: 7,
                    onPressed: () {
                      FirebaseAuth.instance.signOut().then(
                            (value) => Get.offAll(
                          LoginScreen(),
                        ),
                      );
                    },
                    text: 'Logout',
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}