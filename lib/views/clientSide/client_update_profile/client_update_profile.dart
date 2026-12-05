import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/main.dart';
import 'package:landabout/views/authentication/login/login.dart';
import 'package:landabout/views/ownerSide/update_profile/update_profile_controller.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_new_header.dart';
import 'package:landabout/widgets/custom_text_field.dart';
import 'package:landabout/widgets/validations.dart';

import 'client_update_profile_controller/client_update_profile_controller.dart';

class ClientUpdateProfile extends StatelessWidget {
  final clientUpdateController = Get.put(ClientUpdateProfileController());

  ClientUpdateProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: Form(
        key: clientUpdateController.signupKey,
        child: Column(
          children: [
            const CustomNewHeader(text: 'Update Profile', isBackArrow: true),
            Expanded(
              child: ListView(
                children: [
                  StreamBuilder(
                    stream: FirebaseFirestore.instance
                        .collection('Users')
                        .doc(auth.currentUser!.uid)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const SizedBox();
                      }
                      if (!snapshot.hasData) {
                        return const SizedBox();
                      }

                      clientUpdateController.nameController.text =
                          snapshot.data!['userName'];
                      clientUpdateController.emailController.text =
                          snapshot.data!['email'];
                      clientUpdateController.phoneController.text =
                          snapshot.data!['phone'];
                      clientUpdateController.passwordController.text =
                          snapshot.data!['password'];

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          children: [
                            const SizedBox(height: 25),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "Update Your",
                                      style: TextStyle(
                                          color: AppColors.seaBlue,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 20),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text(
                                      "Profile",
                                      style: TextStyle(
                                          color: AppColors.darkBlue,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 20),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Text(
                                  "Enter data below to update your profile.",
                                ),
                              ],
                            ),
                            const SizedBox(height: 50),
                            Column(
                              children: [
                                CustomTextField(
                                    prefixIcon: const Icon(
                                      Icons.person,
                                      size: 18,
                                      color: AppColors.darkBlue,
                                    ),
                                    hintText: 'Full name',
                                    keyboardType: TextInputType.name,
                                    textEditingController:
                                        clientUpdateController.nameController,
                                    fillColor: AppColors.lightGrey,
                                    onValidate: (value) {
                                      return isNameValid(value!);
                                    }),
                                const SizedBox(height: 15),
                                CustomTextField(
                                    enabled: false,
                                    prefixIcon: const Icon(
                                      Icons.email,
                                      size: 16,
                                      color: AppColors.darkBlue,
                                    ),
                                    hintText: 'Email',
                                    keyboardType: TextInputType.emailAddress,
                                    textEditingController:
                                        clientUpdateController.emailController,
                                    fillColor: AppColors.lightGrey,
                                    onValidate: (value) {
                                      return isEmailValid(value!);
                                    }),
                                const SizedBox(height: 15),
                                CustomTextField(
                                  prefixIcon: const Icon(
                                    Icons.phone_iphone,
                                    size: 16,
                                    color: AppColors.darkBlue,
                                  ),
                                  hintText: 'Phone number',
                                  textEditingController:
                                      clientUpdateController.phoneController,
                                  keyboardType: TextInputType.phone,
                                  fillColor: AppColors.lightGrey,
                                  onValidate: (value) {
                                    return isPhoneValid(value!);
                                  },
                                ),
                                const SizedBox(height: 15),
                                CustomTextField(
                                  enabled: false,
                                  prefixIcon: const Icon(
                                    Icons.lock,
                                    size: 16,
                                    color: AppColors.darkBlue,
                                  ),
                                  suffixIcon: const InkWell(
                                      child: Padding(
                                    padding: EdgeInsets.only(right: 18.0),
                                    child: Icon(
                                      Icons.visibility_off,
                                      color: AppColors.darkBlue,
                                      size: 18,
                                    ),
                                  )),
                                  hintText: 'Password',
                                  textEditingController:
                                      clientUpdateController.passwordController,
                                  fillColor: AppColors.lightGrey,
                                  onValidate: (value) {
                                    return isPasswordValid(value!);
                                  },
                                ),
                                // const SizedBox(
                                //   height: 15,
                                // ),
                                // CustomTextField(
                                //   prefixIcon: const Icon(
                                //     Icons.lock,
                                //     size: 16,
                                //     color: AppColors.darkBlue,
                                //   ),
                                //   suffixIcon: const InkWell(
                                //       child: Padding(
                                //         padding: EdgeInsets.only(right: 18.0),
                                //         child: Icon(
                                //           Icons.visibility_off,
                                //           color: AppColors.darkBlue,
                                //           size: 18,
                                //         ),
                                //       )),
                                //   hintText: 'Confirm Password',
                                //   textEditingController:
                                //   updateController.confirmPasswordController,
                                //   fillColor: AppColors.lightGrey,
                                //   onValidate: (value) {
                                //     return isConfirmPassword(
                                //         value!,
                                //         updateController
                                //             .passwordController.value.text);
                                //   },
                                // ),
                                const SizedBox(height: 70),
                              ],
                            ),
                            CustomButtons(
                              text: 'Update Profile',
                              onPressed: () {
                                if (clientUpdateController
                                    .signupKey.currentState!
                                    .validate()) {
                                  FirebaseFirestore.instance
                                      .collection('Users')
                                      .doc(auth.currentUser!.uid)
                                      .update({
                                    'email': clientUpdateController
                                        .emailController.text,
                                    'password': clientUpdateController
                                        .passwordController.text,
                                    'phone': clientUpdateController
                                        .phoneController.text,
                                    'userName': clientUpdateController
                                        .nameController.text,
                                  });
                                  Get.back();
                                }
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
