import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/main.dart';
import 'package:landabout/views/authentication/forget_password/forget_password_controller/forget_password_controller.dart';
import 'package:landabout/views/authentication/login/login.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_header.dart';
import 'package:landabout/widgets/custom_text_field.dart';
import 'package:landabout/widgets/validations.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({Key? key}) : super(key: key);
  final forgetController = Get.put(ForgetController());
  final _forgetFormKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const CustomHeader(isBackArrow: true),
            const SizedBox(
              height: 100,
            ),
            Expanded(
              child: ListView(
                children: [
                  Form(
                    key: _forgetFormKey,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: Column(
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10.0),
                            child: Text(
                              'Please enter your email to reset your password',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          CustomTextField(
                              prefixIcon: const Icon(
                                Icons.email,
                                size: 16,
                                color: AppColors.darkBlue,
                              ),
                              hintText: 'Email',
                              textEditingController:
                                  forgetController.resetEmailController,
                              fillColor: AppColors.lightGrey,
                              onValidate: (value) {
                                return isEmailValid(value!);
                              }),
                          const SizedBox(
                            height: 40,
                          ),
                          CustomButtons(
                              onPressed: () {
                                if (_forgetFormKey.currentState!.validate()) {

                                  forgetController.resetAccount();
                                  showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          elevation: 3,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 0, vertical: 18),
                                          title: Image.asset(
                                            'assets/images/sent_email.jpg',
                                            height: 80,
                                          ),
                                          content: const Text(
                                              textAlign: TextAlign.center,
                                              "A reset link is sent to your email. Please check your email."),
                                          actions: [
                                            Center(
                                              child: SizedBox(
                                                width: 130,
                                                height: 45,
                                                child: CustomButtons(
                                                    onPressed: () {
                                                      Get.offAll(
                                                          () => LoginScreen());
                                                    },
                                                    text: 'Okay'),
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            )
                                          ],
                                        );
                                      });

                                }
                              },
                              text: 'Reset')
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
