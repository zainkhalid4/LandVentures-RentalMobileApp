import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/widgets/auth_method_widget.dart';

class ForgetController extends GetxController{
  final resetEmailController=TextEditingController();

  void resetAccount() async {
     AuthMethods().resetPassword(verifiedEmail: resetEmailController.text);
  }
}