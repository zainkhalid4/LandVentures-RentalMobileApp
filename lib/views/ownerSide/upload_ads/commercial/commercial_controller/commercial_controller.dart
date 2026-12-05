import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:landabout/main.dart';
import 'package:landabout/views/ownerSide/upload_ads/commercial/commercial_model/commercial_model.dart';
import 'package:landabout/views/view_ad_details/view_ad_details.dart';

class CommercialController extends GetxController {
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  ///Text Editing Controller
  final commercialFormKey=GlobalKey<FormState>();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final cityController = TextEditingController();
  final areaController = TextEditingController();
  final sizeController = TextEditingController();
  final sizeSelectController = TextEditingController();

  var isSelected = 0.obs;
  var propertyType = ''.obs;
  var rooms = ''.obs;
  var bath = ''.obs;
  var roomSelected = 100.obs;
  var bathSelected = 100.obs;

  List<CommercialModel> categoryList = [
    CommercialModel(iconData: Icons.house_outlined, text: 'Shop'),
    CommercialModel(iconData: Icons.apartment_outlined, text: 'Office'),
    CommercialModel(iconData: Icons.home_outlined, text: 'Warehouse'),
    CommercialModel(iconData: Icons.house_siding_outlined, text: 'Gym'),
    CommercialModel(iconData: Icons.house_siding_outlined, text: 'Building'),
  ];

  List<CommercialRoomModel> roomsList = [
    CommercialRoomModel(text: '0'),
    CommercialRoomModel(text: '1'),
    CommercialRoomModel(text: '2'),
    CommercialRoomModel(text: '3'),
    CommercialRoomModel(text: '4'),
    CommercialRoomModel(text: '5'),
    CommercialRoomModel(text: '6'),
    CommercialRoomModel(text: '7'),
    CommercialRoomModel(text: '8'),
    CommercialRoomModel(text: '9'),
    CommercialRoomModel(text: '10+'),
  ].obs;

  // List<CommercialRoomModel> roomsList5 = [
  //   CommercialRoomModel(text: '0'),
  //   CommercialRoomModel(text: '1'),
  //   CommercialRoomModel(text: '2'),
  //   CommercialRoomModel(text: '3'),
  //   CommercialRoomModel(text: '4'),
  // ].obs;
  List<CommercialRoomModel> bathList = [
    CommercialRoomModel(text: '1'),
    CommercialRoomModel(text: '2'),
    CommercialRoomModel(text: '3'),
    CommercialRoomModel(text: '4'),
    CommercialRoomModel(text: '5'),
    CommercialRoomModel(text: '6'),
    CommercialRoomModel(text: '7'),
    CommercialRoomModel(text: '8'),
    CommercialRoomModel(text: '9'),
    CommercialRoomModel(text: '10+'),
  ].obs;

  ///City dropdown list
  final cityDropDownValue = 'Please select the city'.obs;
  final cityDropDownList = [
    'Islamabad',
  ];

  ///Areas of city list
  final areaDropDownValue = 'Search area within a city'.obs;
  final areaDropDownList = [
    'G-6',
    'G-7',
    'G-8',
    'G-9',
    'G-10',
    'G-11',
    'F-6',
    'F-7',
    'F-8',
    'F-10',
    'F-11',
    'I-8',
    'I-9',
    'I-10',
  ];

  ///Size of property list

  final sizeDropDownValue = 'Select the size'.obs;
  final sizeDropDownList = [
    'Marla',
    'Kanal',
    'sq. ft',
  ];

  var imageFileList = [].obs;
  RxList<String> propertyImagesUrls = <String>[].obs;

  Future getImage() async {
    ImagePicker picker = ImagePicker();
    await picker
        .pickMultiImage(
      requestFullMetadata: true,
    )
        .then((xFile) async {
      if (xFile != null) {
        for (var element in xFile) {
          imageFileList.add(element);
        }
      }
    });
  }

  // var imageFileList = [].obs;
  // RxList<String> propertyListUrls = <String>[].obs;
  //
  // // void selectImages() async {
  // //   final List<XFile> selectedImages = await imagePicker.pickMultiImage();
  // //   if (selectedImages.isNotEmpty) {
  // //     imageFileList.addAll(selectedImages);
  // //   }
  // // }
  //
  // Future getImage() async {
  //   ImagePicker picker = ImagePicker();
  //   await picker
  //       .pickMultiImage(
  //           maxHeight: 500, maxWidth: 500, requestFullMetadata: true)
  //       .then((xFile) {
  //     if (xFile != null) {
  //       for (var element in xFile) {
  //         imageFileList.add(element);
  //       }
  //     }
  //   });
  //   uploadImage(imageFileList);
  // }

  uploadImage(images) async {
    for (int i = 0; i < images.length; i++) {
      Reference ref = FirebaseStorage.instance
          .ref('images')
          .child(DateTime.now().millisecondsSinceEpoch.toString());
      await ref.putFile(File(images[i].path)).then((p0) async {
        propertyImagesUrls.add(await p0.ref.getDownloadURL());
      }).whenComplete(() {
        if (i == images.length - 1) {
          uploadCommercialAd();
        }
      });
    }
  }

  // uploadImage(images) async {
  //   images.forEach((element) async {
  //     Reference ref = FirebaseStorage.instance
  //         .ref('UserData')
  //         .child(DateTime.now().millisecondsSinceEpoch.toString());
  //     UploadTask uploadTask = ref.putFile(File(element.path));
  //     TaskSnapshot snapshot = await uploadTask;
  //     propertyListUrls.add(await snapshot.ref.getDownloadURL());
  //
  //     print(propertyListUrls[0].toString());
  //   });
  // }

  updatePropertyType() {
    for (int i = 0; i < categoryList.length; i++) {
      if (isSelected.value == i) {
        propertyType.value = categoryList[i].text;
      }
    }
  }

  updateNoOfRooms() {
    for (int i = 0; i < roomsList.length; i++) {
      if (roomSelected.value == i) {
        rooms.value = roomsList[i].text;
      }
    }
  }

  updateWash() {
    for (int i = 0; i < bathList.length; i++) {
      if (bathSelected.value == i) {
        bath.value = bathList[i].text;
      }
    }
  }

  /// Add Property to Firebase
  uploadCommercialAd() async {
    await FirebaseFirestore.instance.collection("Properties").add({
      "ownerId": auth.currentUser!.uid,
      "uploadTime": DateTime.now(),
      "propertyType": propertyType.value,
      "city": cityController.text,
      "area": areaController.text,
      "landSize": sizeController.text,
      "landScaleType": sizeSelectController.text,
      "price": int.parse(priceController.text),
      "bedrooms": rooms.value,
      "baths": bath.value,
      "adType": "commercial",
      "desc": descriptionController.text,
      "images": propertyImagesUrls
    }).then((value) {
      Get.off(ViewAddDetails());
    });
  }
}
