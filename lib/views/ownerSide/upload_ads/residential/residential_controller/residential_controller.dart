import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:landabout/main.dart';
import 'package:landabout/views/ownerSide/upload_ads/residential/residential_model/residential_model.dart';
import 'package:landabout/views/view_ad_details/view_ad_details.dart';
import 'package:landabout/views/view_ads/view_all_ads.dart';

class ResidentialController extends GetxController {
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  ///Text Editing Controller
  final residentialFormKey=GlobalKey<FormState>();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final cityController = TextEditingController();
  final areaController = TextEditingController();
  // final sizeController = TextEditingController(text: "1") .obs;
  final sizeController = TextEditingController();
  final sizeSelectController = TextEditingController();
 // var isChanged = false.obs;

  var isSizeSelected=0.obs;
  var isSelected = 0.obs;
  var propertyType = ''.obs;
  var rooms = ''.obs;
  var bath = ''.obs;
  var roomSelected = 100.obs;
  var bathSelected = 100.obs;

  List<ResidentialModel> categoryList = [
    ResidentialModel(iconData: Icons.house_outlined, text: 'House'),
    ResidentialModel(iconData: Icons.apartment_outlined, text: 'Flat'),
    ResidentialModel(iconData: Icons.home_outlined, text: 'Upper Portion'),
    ResidentialModel(
        iconData: Icons.house_siding_outlined, text: 'Lower Portion'),
    ResidentialModel(iconData: Icons.house_siding_outlined, text: 'Annexe'),
  ];
  List<ResidentialRoomModel> roomsList = [
    ResidentialRoomModel(text: 'Studio'),
    ResidentialRoomModel(text: '1'),
    ResidentialRoomModel(text: '2'),
    ResidentialRoomModel(text: '3'),
    ResidentialRoomModel(text: '4'),
    ResidentialRoomModel(text: '5'),
    ResidentialRoomModel(text: '6'),
    ResidentialRoomModel(text: '7'),
    ResidentialRoomModel(text: '8'),
    ResidentialRoomModel(text: '9'),
    ResidentialRoomModel(text: '10+'),
  ].obs;

  // List<ResidentialRoomModel> roomsList5 = [
  //   ResidentialRoomModel(text: 'Studio'),
  //   ResidentialRoomModel(text: '1'),
  //   ResidentialRoomModel(text: '2'),
  //   ResidentialRoomModel(text: '3'),
  //   ResidentialRoomModel(text: '4'),
  // ].obs;

  List<ResidentialRoomModel> bathList = [
    ResidentialRoomModel(text: '1'),
    ResidentialRoomModel(text: '2'),
    ResidentialRoomModel(text: '3'),
    ResidentialRoomModel(text: '4'),
    ResidentialRoomModel(text: '5'),
    ResidentialRoomModel(text: '6'),
    ResidentialRoomModel(text: '7'),
    ResidentialRoomModel(text: '8'),
    ResidentialRoomModel(text: '9'),
    ResidentialRoomModel(text: '10+'),
  ].obs;

  ///City dropdown list
  final cityDropDownList = [
    'Islamabad',
  ];

  ///Areas of city list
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

  uploadImage(images) async {
    for (int i = 0; i < images.length; i++) {
      Reference ref = FirebaseStorage.instance
          .ref('images')
          .child(DateTime.now().millisecondsSinceEpoch.toString());
      await ref.putFile(File(images[i].path)).then((p0) async {
        propertyImagesUrls.add(await p0.ref.getDownloadURL());
      }).whenComplete(() {
        if (i == images.length - 1) {
          uploadResidentialAd();
        }
      });
    }
  }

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
  uploadResidentialAd() async {
    await FirebaseFirestore.instance.collection("Properties").add({
      "ownerId": auth.currentUser!.uid,
      "uploadTime": DateTime.now(),
      "propertyType": propertyType.value,
      "city": cityController.text,
      "area": areaController.text,
      "landSize": sizeController.value.text,
      "landScaleType": sizeSelectController.text,
      "price": int.parse(priceController.text),
      "bedrooms": rooms.value,
      "baths": bath.value,
      "adType": "residential",
      "desc": descriptionController.text,
      "images": propertyImagesUrls
    }).whenComplete(() =>  Get.off(ViewAddDetails()));


    //     .then((value) {
    //   Get.off(ViewAddDetails());
    // });
  }
}
