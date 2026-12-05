import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/view_ads/view_all_ads.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_dropdown/custom_dropdown.dart';
import 'package:landabout/widgets/custom_dropdown/custom_search_able_dropdown.dart';
import 'package:landabout/widgets/custom_text_field.dart';
import 'commercial_controller/commercial_controller.dart';
import 'commercial_widgets/commercial_room_widget.dart';
import 'commercial_widgets/commercial_widget.dart';

class CommercialArea extends StatelessWidget {
  CommercialArea({Key? key}) : super(key: key);
  final commercialController = Get.put(CommercialController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: commercialController.commercialFormKey,
        child: ListView(
          children: [
            Wrap(
              runSpacing: 10,
              spacing: 10,
              children: List.generate(
                commercialController.categoryList.length,
                (index) {
                  return GestureDetector(
                    onTap: () {
                      commercialController.isSelected.value = index;
                    },
                    child: Obx(
                      () => CommercialWidget(
                        iconData:
                            commercialController.categoryList[index].iconData,
                        text: commercialController.categoryList[index].text,
                        borderColor:
                            commercialController.isSelected.value == index
                                ? Colors.red
                                : AppColors.grey,
                        textColor:
                            commercialController.isSelected.value == index
                                ? Colors.black54
                                : AppColors.grey,
                        width: commercialController.categoryList[index].text ==
                                    'Shop' ||
                                commercialController.categoryList[index].text ==
                                    'Office' ||
                                commercialController.categoryList[index].text ==
                                    'Gym'
                            ? 100
                            : commercialController.categoryList[index].text ==
                                    'Building'
                                ? 130
                                : 150,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 15),
            Column(
              children: [
                const SizedBox(height: 20),
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Please select the city',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.seaBlue),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                CustomDropDown(
                  hintText: 'Please select the city',
                  dropDownController: commercialController.cityController,
                  dropDownList: commercialController.cityDropDownList,
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Please select the area for property',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.seaBlue),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                CustomSearchableDropDown(
                  hintText: 'Search area within a city',
                  controller: commercialController.areaController,
                  list: commercialController.areaDropDownList,
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'What is the size of your property?',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.seaBlue),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Flexible(
                      child: CustomTextField(
                        textEditingController:
                            commercialController.sizeController,
                        fillColor: AppColors.lightGrey,
                        keyboardType: TextInputType.number,
                        onValidate: (value) {
                          if (value!.isEmpty) {
                            return "Please enter property size";
                          }
                        },
                        hintText: 'Select size',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: CustomDropDown(
                        hintText: 'Select the property size',
                        dropDownController:
                            commercialController.sizeSelectController,
                        dropDownList: commercialController.sizeDropDownList,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'What is asking price?',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.seaBlue),
                  ),
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  hintText: 'Enter property price',
                  textEditingController: commercialController.priceController,
                  fillColor: AppColors.lightGrey,
                  keyboardType: TextInputType.number,
                  onValidate: (value) {
                    if (value!.isEmpty) {
                      return "Please enter property price";
                    }
                  },
                  // textColor: AppColors.darkBlue,
                  suffixIcon: const Padding(
                    padding: EdgeInsets.only(top: 17.0, left: 8),
                    child: Text(
                      'PKR',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.darkBlue,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'How many rooms it has?',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.seaBlue),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      growable: true,
                      commercialController.roomsList.length,
                      (index) {
                        return GestureDetector(
                          onTap: () {
                            commercialController.roomSelected.value = index;
                          },
                          child: Obx(
                            () => Padding(
                              padding: const EdgeInsets.all(3.0),
                              child: CommercialRoomsWidget(
                                height: 35,
                                width: 50,
                                text:
                                    commercialController.roomsList[index].text,
                                borderColor:
                                    commercialController.roomSelected.value ==
                                            index
                                        ? Colors.red
                                        : AppColors.grey,
                                textColor:
                                    commercialController.roomSelected.value ==
                                            index
                                        ? Colors.black54
                                        : AppColors.grey,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(
                  height: 13,
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'How many bathrooms does it has?',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.seaBlue),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      growable: true,
                      commercialController.bathList.length,
                      (index) {
                        return GestureDetector(
                          onTap: () {
                            commercialController.bathSelected.value = index;
                          },
                          child: Obx(
                            () => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 3.0),
                              child: CommercialRoomsWidget(
                                height: 35,
                                width: 50,
                                text: commercialController.bathList[index].text,
                                borderColor:
                                    commercialController.bathSelected.value ==
                                            index
                                        ? Colors.red
                                        : AppColors.grey,
                                textColor:
                                    commercialController.bathSelected.value ==
                                            index
                                        ? Colors.black54
                                        : AppColors.grey,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'What do you love about this place?',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.seaBlue),
                  ),
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  maxLines: 5,
                  hintText: 'Describe your property in detail',
                  textEditingController:
                      commercialController.descriptionController,
                  fillColor: AppColors.lightGrey,
                  keyboardType: TextInputType.multiline,
                  onValidate: (value) {
                    if (value!.isEmpty) {
                      return "Please enter property description.";
                    }
                  },
                ),
                const SizedBox(height: 20),
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Upload your property images.',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.seaBlue),
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Property with images of good quality \nClick on button to upload images \nGenerate 8x more leads',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      color: AppColors.seaBlue,
                      fontSize: 13.5,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    SizedBox(
                      child: DottedBorder(
                        padding: const EdgeInsets.all(32),
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(10),
                        color: AppColors.darkBlue,
                        child: GestureDetector(
                          onTap: () {
                            commercialController.getImage();
                          },
                          child: const Icon(
                            Icons.add,
                            size: 50,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: SizedBox(
                        height: 115,
                        child: Obx(
                          () => ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                commercialController.imageFileList.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(
                                    File(
                                      commercialController
                                          .imageFileList[index].path,
                                    ),
                                    height: 100,
                                    width: 100,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 45,
                  child: CustomButtons(
                    isBorder: true,
                    onPressed: () async {
                      if (commercialController.commercialFormKey.currentState!
                          .validate()) {
                        commercialController.updatePropertyType();
                        commercialController.updateNoOfRooms();
                        commercialController.updateWash();
                        debugPrint(commercialController.propertyType.value);
                        debugPrint(commercialController.cityController.text);
                        debugPrint(commercialController.areaController.text);
                        debugPrint(commercialController.sizeController.text);
                        debugPrint(
                            commercialController.sizeSelectController.text);
                        debugPrint(commercialController.priceController.text);
                        debugPrint(commercialController.rooms.value);
                        debugPrint(commercialController.bath.value);
                        debugPrint(
                            commercialController.descriptionController.text);
                        debugPrint(commercialController.imageFileList.length
                            .toString());

                        await commercialController
                            .uploadImage(commercialController.imageFileList);
                      }

                      //     .then((value) async {
                      //   await residentialController.uploadResidentialAd();
                      // });
                    },
                    text: 'Upload Your Ad',
                    backgroundColor: AppColors.lightGrey,
                    textColor: AppColors.darkBlue,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 50,
            )
          ],
        ),
      ),
    );
  }
}
