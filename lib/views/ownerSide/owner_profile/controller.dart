import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../main.dart';

class OwnerProfileController extends GetxController {


  @override
  void onInit() {
    // TODO: implement onInit

    FirebaseFirestore.instance
        .collection('Users')
        .doc(auth.currentUser!.uid)
        .get().then((value){
          imageUrl.value = value['profilePic'];
    });
    super.onInit();
  }
  /// Image Picker Function
  RxString imagePath = ''.obs;
  var imageUrl = ''.obs;

  getImage() async {
    final ImagePicker imagePicker = ImagePicker();
    final image = await imagePicker.pickImage(source: ImageSource.gallery);
    if (image == null) {
      imagePath.value = "";
    } else {
      imagePath.value = image.path.toString();
      uploadImage();
    }
  }

  uploadImage() async {
    Reference ref = FirebaseStorage.instance
        .ref('images')
        .child(DateTime.now().millisecondsSinceEpoch.toString());
    UploadTask uploadTask = ref.putFile(File(imagePath.value));
    TaskSnapshot snapshot = await uploadTask;
    imageUrl.value = await snapshot.ref.getDownloadURL();
    debugPrint(imageUrl.value);

    await FirebaseFirestore.instance
        .collection("Users")
        .doc(auth.currentUser!.uid)
        .update({"profilePic": imageUrl.value});
  }
}
