import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/main.dart';
import 'package:landabout/views/authentication/signup/signup_controller/signup_controller.dart';
import 'package:landabout/views/authentication/verify/verify_controller/verify_controller.dart';
import 'package:landabout/views/clientSide/client_bottom_nav_bar/client_bottom_nav_bar.dart';
import 'package:landabout/views/ownerSide/bottom_nav_bar/owner_bottom_nav_bar.dart';
import 'package:landabout/views/ownerSide/owner_home_page/owner_home_page.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_header.dart';
import 'package:pinput/pinput.dart';

class VerifyScreen extends StatelessWidget {
  VerifyScreen({Key? key}) : super(key: key);
  final verifyScreenController = Get.put(VerifyController());
  final _verifyPhoneFormKey = GlobalKey<FormState>();
  final signUpController = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    var code = '';
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Form(
          key: _verifyPhoneFormKey,
          child: Column(
            children: [
              const CustomHeader(
                isBackArrow: true,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 30),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 25,
                        ),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Enter the",
                                  style: TextStyle(
                                      color: AppColors.seaBlue,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  "code",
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
                            Text('Enter the 6 digit code that we just sent you.'),
                          ],
                        ),
                        const SizedBox(
                          height: 70,
                        ),
                        Pinput(
                          //  controller: controller.otpController,
                          length: 6,
                          onTap: () {},
                          onChanged: (value) {
                            code = value;
                          },
                          controller: verifyScreenController.verifyCodeController,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          defaultPinTheme: PinTheme(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                  border:
                                      Border.all(width: 1, color: Colors.black),
                                  borderRadius: BorderRadius.circular(6))),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        CustomButtons(
                          onPressed: () async {
                            // PhoneAuthCredential credential =
                            //     PhoneAuthProvider.credential(
                            //         verificationId: SignupController.verify,
                            //         smsCode: code);
                            // // Sign the user in (or link) with the credential
                            // await auth.signInWithCredential(credential);
                            // if (_verifyPhoneFormKey.currentState!.validate()) {
                            //   debugPrint(Get.find<SignupController>()
                            //       .userDropDownValue
                            //       .value);
                            //   // if (userDropDownValue.value == "Owner") {
                            //   //   Get.to( OwnerBottomNavigationBar());
                            //   // } else {
                            //   //   Get.to( ClientBottomNavigationBar());
                            //   // }
                            //   if (Get.find<SignupController>()
                            //           .userDropDownValue
                            //           .value ==
                            //       'Owner') {
                            //     Get.to(() => OwnerBottomNavigationBar());
                            //   }else {
                            //     Get.to( ClientBottomNavigationBar());
                            //   }
                            // }
                            // Get.to(() => VerifyScreen());

                            /// Email Code
                            if (_verifyPhoneFormKey.currentState!.validate()) {
                              if (signUpController.otpCode ==
                                  verifyScreenController
                                      .verifyCodeController.text) {
                                if (signUpController.userDropDownValue.value ==
                                    "Owner") {
                                  Get.offAll(OwnerBottomNavigationBar());
                                } else {
                                  Get.offAll(ClientBottomNavigationBar());
                                }
                              }

                              signUpController.otpGenerator();
                            }
                          },
                          text: 'Verify Code',
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
