import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/main.dart';
import 'package:landabout/views/authentication/verify/verify.dart';
import 'package:landabout/views/clientSide/client_bottom_nav_bar/client_bottom_nav_bar.dart';
import 'package:landabout/views/ownerSide/bottom_nav_bar/owner_bottom_nav_bar.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server/gmail.dart';

class SignupController extends GetxController {
  /// This is form key for form validations
  final signupKey = GlobalKey<FormState>();


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    otpGenerator();
  }
  /// Text fields controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final userDropDownValue = 'Owner'.obs;
  final userDropDownList = [
    'Owner',
    'Client',
  ];
  RxString otpCode= "000000".obs;

  otpGenerator(){
     otpCode.value = Random().nextInt(999999).toString().padLeft(6, '0');
  }


  var dropDownError = false.obs;
  void resetTextField() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  }

  static String verify = '';

  /// This is for hide and show password
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  /// Firebase authentication functions
  Future<String?> registerUser() async {
    try {
      await auth
          .createUserWithEmailAndPassword(
              email: emailController.text, password: passwordController.text)
          .then((value) async {
        await FirebaseFirestore.instance
            .collection('Users')
            .doc(auth.currentUser!.uid)
            .set({
          "userName": nameController.text,
          "email": emailController.text,
          "phone": phoneController.text,
          "userType": userDropDownValue.value,
          "password": passwordController.text,
          "profilePic": "",
        });

        sendEmailOtp(email: emailController.text, otp: otpCode.value);


        debugPrint(otpCode.toString());
      });
      Get.snackbar('Success', 'You have successfully Signup!',
          snackPosition: SnackPosition.BOTTOM);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak password') {

        return 'your password is weak';
      } else if (e.code == 'Email already in use') {
        return 'The another account exist for that email';
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  ///This is email auth function

  ///This is phone auth function
  void phoneAuth() async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneController.text,
      verificationCompleted: (PhoneAuthCredential credential) {},
      verificationFailed: (FirebaseAuthException e) {},
      codeSent: (String verificationId, int? resendToken) {
        SignupController.verify = verificationId;
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
  }

  void sendEmailOtp({required String email, required String otp}) async {
    String username = 'zayn.official0110@gmail.com';
    String password = 'cb429024';

    final smtpServer = gmail(username, password);
    final message = Message()
      ..from = Address(username, "Land Ventures")
      ..recipients.add(email)
      ..subject = 'Verify your email'
      ..text = 'This is the plain text.\nThis is line 2 of the text part.'
      ..html = "<h1>$otp</h1>\n<p>Verification code for Land Ventures app.</p>";

    try {
      final sendReport = await send(message, smtpServer);
      debugPrint('Message sent:$sendReport');
      await Get.to(VerifyScreen())?.then((value) {
        nameController.clear();
        emailController.clear();
        phoneController.clear();
        passwordController.clear();
        confirmPasswordController.clear();
        userDropDownValue.value = '';

      });
    } on MailerException catch (e) {
      debugPrint('Message not sent.${e.message}');
      for (var p in e.problems) {
        debugPrint('Problem: ${p.code}: ${p.msg}');
      }
    }
  }
}
