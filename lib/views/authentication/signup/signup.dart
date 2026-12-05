import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/authentication/login/login.dart';
import 'package:landabout/views/authentication/signup/signup_controller/signup_controller.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_dropdown/custom_dropdown_text_fields.dart';
import 'package:landabout/widgets/custom_header.dart';
import 'package:landabout/widgets/custom_text_field.dart';
import 'package:landabout/widgets/validations.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({Key? key}) : super(key: key);
  final signupController = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    signupController.otpGenerator();
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: SafeArea(
        child: Form(
          key: signupController.signupKey,
          child: Column(
            children: [
              const CustomHeader(isBackArrow: true),
              Expanded(
                child: ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
                                    "Create your",
                                    style: TextStyle(
                                        color: AppColors.seaBlue,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 20),
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    "account",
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
                                  "Let's explore the things about property that you need"),
                            ],
                          ),
                          const SizedBox(
                            height: 50,
                          ),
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
                                      signupController.nameController,
                                  fillColor: AppColors.lightGrey,
                                  onValidate: (value) {
                                    return isNameValid(value!);
                                  }),
                              const SizedBox(
                                height: 15,
                              ),
                              CustomTextField(
                                  prefixIcon: const Icon(
                                    Icons.email,
                                    size: 16,
                                    color: AppColors.darkBlue,
                                  ),
                                  hintText: 'Email',
                                  keyboardType: TextInputType.emailAddress,
                                  textEditingController:
                                      signupController.emailController,
                                  fillColor: AppColors.lightGrey,
                                  onValidate: (value) {
                                    return isEmailValid(value!);
                                  }),
                              const SizedBox(
                                height: 15,
                              ),
                              CustomTextField(
                                prefixIcon: const Icon(
                                  Icons.phone_iphone,
                                  size: 16,
                                  color: AppColors.darkBlue,
                                ),
                                hintText: 'Phone number',
                                textEditingController:
                                    signupController.phoneController,
                                keyboardType: TextInputType.phone,
                                fillColor: AppColors.lightGrey,
                                onValidate: (value) {
                                  return isPhoneValid(value!);
                                },
                              ),
                              const SizedBox(height: 15),
                              CustomDropDownWidget(
                                prefixIcon: const Padding(
                                  padding: EdgeInsets.only(left: 15.0),
                                  child: Icon(
                                    Icons.person,
                                    size: 16,
                                    color: AppColors.darkBlue,
                                  ),
                                ),
                                value: signupController.userDropDownList[0],
                                list: signupController.userDropDownList,
                                onChange: (value) {
                                  signupController.userDropDownValue.value =
                                      value!;
                                },
                              ),
                              const SizedBox(height: 15),
                              Obx(
                                () {
                                  return CustomTextField(
                                    prefixIcon: const Icon(
                                      Icons.lock,
                                      size: 16,
                                      color: AppColors.darkBlue,
                                    ),
                                    obscureText:
                                        signupController.isPasswordHidden.value,
                                    suffixIcon: InkWell(
                                      onTap: () {
                                        signupController
                                                .isPasswordHidden.value =
                                            !signupController
                                                .isPasswordHidden.value;
                                      },
                                      child: signupController
                                                  .isPasswordHidden.value ==
                                              true
                                          ? const Padding(
                                              padding:
                                                  EdgeInsets.only(right: 18.0),
                                              child: Icon(
                                                Icons.visibility_off,
                                                color: AppColors.darkBlue,
                                                size: 18,
                                              ),
                                            )
                                          : const Padding(
                                              padding:
                                                  EdgeInsets.only(right: 18.0),
                                              child: Icon(
                                                Icons.visibility,
                                                color: AppColors.darkBlue,
                                                size: 18,
                                              ),
                                            ),
                                    ),
                                    hintText: 'Password',
                                    textEditingController:
                                        signupController.passwordController,
                                    fillColor: AppColors.lightGrey,
                                    onValidate: (value) {
                                      return isPasswordValid(value!);
                                    },
                                  );
                                },
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Obx(
                                () {
                                  return CustomTextField(
                                    prefixIcon: const Icon(
                                      Icons.lock,
                                      size: 16,
                                      color: AppColors.darkBlue,
                                    ),
                                    obscureText: signupController
                                        .isConfirmPasswordHidden.value,
                                    suffixIcon: InkWell(
                                      onTap: () {
                                        signupController
                                                .isConfirmPasswordHidden.value =
                                            !signupController
                                                .isConfirmPasswordHidden.value;
                                      },
                                      child: signupController
                                                  .isConfirmPasswordHidden
                                                  .value ==
                                              true
                                          ? const Padding(
                                              padding:
                                                  EdgeInsets.only(right: 18.0),
                                              child: Icon(
                                                Icons.visibility_off,
                                                color: AppColors.darkBlue,
                                                size: 18,
                                              ),
                                            )
                                          : const Padding(
                                              padding:
                                                  EdgeInsets.only(right: 18.0),
                                              child: Icon(
                                                Icons.visibility,
                                                color: AppColors.darkBlue,
                                                size: 18,
                                              ),
                                            ),
                                    ),
                                    hintText: 'Confirm Password',
                                    textEditingController: signupController
                                        .confirmPasswordController,
                                    fillColor: AppColors.lightGrey,
                                    onValidate: (value) {
                                      return isConfirmPassword(
                                          value!,
                                          signupController
                                              .passwordController.value.text);
                                    },
                                  );
                                },
                              ),
                              const SizedBox(
                                height: 70,
                              ),
                            ],
                          ),
                          CustomButtons(
                            text: 'Sign up',
                            onPressed: () {
                              if (signupController.signupKey.currentState!
                                  .validate()) {
                                signupController.registerUser();
                              }
                            },
                          ),
                          TextButton(
                              onPressed: () {
                                Get.to(LoginScreen());
                              },
                              child: const Text(
                                "I have already an account",
                                style: TextStyle(
                                    color: AppColors.seaBlue,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                    decoration: TextDecoration.underline,
                                    decorationThickness: 2),
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
