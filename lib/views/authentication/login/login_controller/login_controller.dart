import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/main.dart';
import 'package:landabout/utils/dialogue.dart';
import 'package:landabout/views/clientSide/client_bottom_nav_bar/client_bottom_nav_bar.dart';
import 'package:landabout/views/clientSide/client_bottom_nav_bar/client_bottom_nav_bar_controller/client_bottom_nav_bar_controller.dart';
import 'package:landabout/views/ownerSide/bottom_nav_bar/owner_bottom_nav_bar.dart';
import 'package:landabout/views/ownerSide/bottom_nav_bar/owner_bottom_nav_bar_controller.dart';

class LoginController extends GetxController {
  ///This is form key for validate forms
  final loginKey = GlobalKey<FormState>();

  ///These are text fields controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isPasswordHidden = true.obs;

  ///This is for reset text fields
  void resetTextController() {
    emailController.clear();
    passwordController.clear();
  }

  ///this is sign in authentication
  Future signIn() async {
    try {
      auth
          .signInWithEmailAndPassword(
              email: emailController.text, password: passwordController.text)
          .catchError(
        (onError) {
          debugPrint("${onError}It is correct");
          customAlertDialog(
            'User Not Found',
            'There is no record against this user to continue our app plz signup first.',
          );
        },
      ).then((value) {
        FirebaseFirestore.instance
            .collection("Users")
            .doc(auth.currentUser!.uid)
            .get()
            .then((value) {
          if (value['userType'] == 'Client') {
            Get.put(ClientBottomNavigationBarController())
                .clientNavIndex
                .value = 0;
            Get.offAll(ClientBottomNavigationBar());
          } else {
            Get.put(OwnerBottomNavigationBarController()).ownerNavIndex.value =
                0;
            Get.offAll(OwnerBottomNavigationBar());
          }
        });
      });
      Get.snackbar('Success', 'You have successfully Login!',
          snackPosition: SnackPosition.BOTTOM);
    } on FirebaseAuthException {
      Get.defaultDialog(
        contentPadding: const EdgeInsets.all(15),
        title: 'User Not Found',
        content: const Text(
          'There is no record against this user to continue our app plz signup first.',
          textAlign: TextAlign.center,
        ),
      );
    }
  }
}
