import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/authentication/forget_password/forget_password.dart';
import 'package:landabout/views/authentication/login/login_controller/login_controller.dart';
import 'package:landabout/views/authentication/signup/signup.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_header.dart';
import 'package:landabout/widgets/custom_text_field.dart';
import 'package:landabout/widgets/validations.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);
  final loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: loginController.loginKey,
          child: Column(
            children: [
              const CustomHeader(),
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
                                    "Let's",
                                    style: TextStyle(
                                        color: AppColors.seaBlue,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 20),
                                  ),
                                  Text(
                                    " Sign In",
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
                                  "Let's start explore about property that you need"),
                            ],
                          ),
                          const SizedBox(
                            height: 50,
                          ),
                          Column(
                            children: [
                              CustomTextField(
                                  prefixIcon: const Icon(
                                    Icons.email,
                                    size: 16,
                                    color: AppColors.darkBlue,
                                  ),
                                  hintText: 'Email',
                                  keyboardType: TextInputType.emailAddress,
                                  textEditingController:
                                      loginController.emailController,
                                  fillColor: AppColors.lightGrey,
                                  onValidate: (value) {
                                    return isEmailValid(value!);
                                  }),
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
                                    obscureText:
                                        loginController.isPasswordHidden.value,
                                    suffixIcon: InkWell(
                                      onTap: () {
                                        loginController.isPasswordHidden.value =
                                            !loginController
                                                .isPasswordHidden.value;
                                      },
                                      child: loginController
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
                                    keyboardType: TextInputType.visiblePassword,
                                    textEditingController:
                                        loginController.passwordController,
                                    fillColor: AppColors.lightGrey,
                                    onValidate: (value) {
                                      return isPasswordValid(value!);
                                    },
                                  );
                                },
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 3.0),
                                child: Container(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                      onPressed: () {
                                        Get.to(() => ForgetPassword());
                                      },
                                      child: const Text(
                                        'Forgot Password',
                                        style: TextStyle(
                                            color: AppColors.darkBlue),
                                      )),
                                ),
                              ),
                              const SizedBox(
                                height: 100,
                              ),
                            ],
                          ),
                          CustomButtons(
                            text: 'Log in',
                            onPressed: () {
                              if (loginController.loginKey.currentState!
                                  .validate()) {
                                loginController.signIn();
                              }
                            },
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("Don't have an account?"),
                              TextButton(
                                  onPressed: () {
                                    Get.to(SignupScreen());
                                  },
                                  child: const Text(
                                    "Sign up",
                                    style: TextStyle(
                                        color: AppColors.darkBlue,
                                        fontWeight: FontWeight.w600),
                                  )),
                            ],
                          ),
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
