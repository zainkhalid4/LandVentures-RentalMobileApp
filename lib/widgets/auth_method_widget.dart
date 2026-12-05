import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/authentication/login/login.dart';
import 'package:landabout/views/ownerSide/owner_home_page/owner_home_page.dart';
import 'package:landabout/views/ownerSide/upload_ads/upload_ads.dart';

abstract class BaseAuth {
  Future<String> signIn({required String email, required String password});

  Future<String> signUp({required String email, required String password});

  Future<User> getCurrentUser();

  Future<void> signOut();

  void resetPassword({required String verifiedEmail});

  Future<String?> changePassword(
      {required oldPassword, required String newPassword});
}

class AuthMethods implements BaseAuth {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  @override
  Future<String> signIn(
      {required String email, required String password}) async {
    try {
      UserCredential user = await firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password)
          .whenComplete(() {});

      if (user.user != null) {
        FirebaseFirestore.instance
            .collection("Users Accounts")
            .doc(user.user!.uid)
            .snapshots()
            .listen(
          (event) {
            if (event['userType'] == 'Owner') {
              Get.to(() => const UploadAds());
            }
          },
        );
        Get.to(() => const OwnerHomePage());
      }

      return user.user!.uid;
    } on FirebaseAuthException catch (e) {
      Get.defaultDialog(
        contentPadding: const EdgeInsets.all(15),
        title: 'User Not Found',
        content: const Text(
          'There is no record against this user to continue our app plz signup first.',
          textAlign: TextAlign.center,
        ),
      );
      return e.code;
    }
  }

  @override
  Future<String> signUp(
      {required String email, required String password}) async {
    try {
      UserCredential user = await firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password);
      // await  Get.to(() => VerifyScreen());
      return user.user!.uid;
    } on FirebaseAuthException catch (e) {
      // showInfoDialog(title: e.code, message: e.message!);
      return e.code;
    }
  }

  @override
  Future<User> getCurrentUser() async {
    User user = firebaseAuth.currentUser!;
    return user;
  }

  @override
  void resetPassword({required String verifiedEmail}) async {
    firebaseAuth.sendPasswordResetEmail(email: verifiedEmail).then((_) {
      //Get.back();
      Get.defaultDialog(
          title: "",
          titleStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              fontFamily: "Poppins",
              color: AppColors.green),
          content: Column(
            children: [
              const Text(
                textAlign: TextAlign.center,
                "We have sent you an email with a link to reset your password.",
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Poppins",
                    color: AppColors.green),
              ),
              const SizedBox(
                height: 10,
              ),
              MaterialButton(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                  height: 40,
                  minWidth: 80,
                  color: AppColors.green,
                  child: const Text("Ok",
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontFamily: "Poppins",
                          color: Colors.white,
                          fontSize: 14)),
                  onPressed: () {
                    Get.offAll(() => LoginScreen());
                  })
            ],
          ));
    }).catchError((error) {
      Get.back();
      // showInfoDialog(title: "Error", message: error.toString());
    });
  }

  @override
  Future<String?> changePassword(
      {required oldPassword, required String newPassword}) async {
    User user = FirebaseAuth.instance.currentUser!;
    AuthCredential credential =
        EmailAuthProvider.credential(email: user.email!, password: oldPassword);

    try {
      await user.reauthenticateWithCredential(credential);
      await user.updatePassword(newPassword);
      Get.back();
      // showInfoDialog(
      //     title: "Success", message: "Password has been updated successfully");
      return null;
    } on FirebaseAuthException catch (error) {
      if (kDebugMode) {
        print(error.message);
      }
      Get.back();
      // showInfoDialog(title: "Failed", message: error.message!);
      // showInfoDialog(title: error.code, message: error.message!);
      return error.code;
    }
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut().then((value) {
      // Get.offAll(()=>SignIn());
      print("Good Byyyyyyyyy");
      print("Good Byyyyyyyyy");
      print("Good Byyyyyyyyy");
      print("Good Byyyyyyyyy");
    });
  }
}
