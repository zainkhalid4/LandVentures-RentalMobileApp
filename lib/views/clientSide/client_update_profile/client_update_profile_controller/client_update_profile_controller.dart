import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ClientUpdateProfileController extends GetxController {
  /// This is form key for form validations
  final signupKey = GlobalKey<FormState>();

  /// Text fields controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void resetTextField() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();


  }
}
