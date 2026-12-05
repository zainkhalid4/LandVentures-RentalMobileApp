import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/ownerSide/upload_ads/upload_ads.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:landabout/widgets/custom_dropdown/custom_dropdown.dart';
import 'package:landabout/widgets/custom_dropdown/custom_search_able_dropdown.dart';
import 'package:landabout/widgets/custom_text_field.dart';
import 'residential_controller/residential_controller.dart';
import 'residential_widget/residential_rooms_widget.dart';
import 'residential_widget/residential_widget.dart';

class ResidentialArea extends StatelessWidget {
  ResidentialArea({Key? key}) : super(key: key);
  final residentialController = Get.put(ResidentialController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: residentialController.residentialFormKey,
        child: ListView(
          children: [
            Wrap(
              runSpacing: 10,
              spacing: 10,
              children: List.generate(
                residentialController.categoryList.length,
                (index) {
                  return GestureDetector(
                    onTap: () {
                      residentialController.isSelected.value = index;
                    },
                    child: Obx(
                      () => ResidentialWidget(
                        iconData:
                            residentialController.categoryList[index].iconData,
                        text: residentialController.categoryList[index].text,
                        borderColor:
                            residentialController.isSelected.value == index
                                ? Colors.red
                                : AppColors.grey,
                        textColor:
                            residentialController.isSelected.value == index
                                ? Colors.black54
                                : AppColors.grey,
                        width: residentialController.categoryList[index].text ==
                                    'House' ||
                                residentialController
                                        .categoryList[index].text ==
                                    'Flat' ||
                                residentialController
                                        .categoryList[index].text ==
                                    'Annexe'
                            ? 110
                            : residentialController.categoryList[index].text ==
                                        'Upper Portion' ||
                                    residentialController
                                            .categoryList[index].text ==
                                        'Lower Portion'
                                ? 140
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
                  dropDownController: residentialController.cityController,
                  dropDownList: residentialController.cityDropDownList,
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
                  controller: residentialController.areaController,
                  list: residentialController.areaDropDownList,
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
                        // onChanged: (value) {
                        //   Get.to(UploadAds());
                        // },
                        textEditingController:
                            residentialController.sizeController,
                        fillColor: AppColors.lightGrey,
                        hintText: 'Select size',
                        keyboardType: TextInputType.number,
                        onValidate: (value) {
                          if ( value!.isEmpty) {
                            return "Please enter property size";
                          }
                          if( GetUtils.isEqual(int.parse(value.toString()), 0)){
                            return "Size should be greater than 0";
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: CustomDropDown(
                        hintText: 'Select the property size',
                        dropDownController:
                            residentialController.sizeSelectController,
                        dropDownList: residentialController.sizeDropDownList,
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
                  textEditingController: residentialController.priceController,
                  fillColor: AppColors.lightGrey,
                  keyboardType: TextInputType.number,
                  onValidate: (value) {
                    if (value!.isEmpty) {
                      return "Please select property price";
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
                    'How many bedrooms it has?',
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
                    child: Obx(
                      () =>
                          /*int.parse(residentialController
                                  .sizeController.value.text
                                  .toString()
                                  .trim())
                              .isLowerThan(6)
                          ? Row(
                              children: List.generate(
                              growable: true,
                              residentialController.roomsList5.length,
                              (index) {
                                return GestureDetector(
                                  onTap: () {
                                    residentialController.roomSelected.value =
                                        index;
                                  },
                                  child: Obx(
                                    () => Padding(
                                      padding: const EdgeInsets.all(3.0),
                                      child: ResidentialRoomsWidget(
                                        height: 35,
                                        width: residentialController
                                                    .roomsList[index].text ==
                                                'Studio'
                                            ? 80
                                            : 50,
                                        text: residentialController
                                            .roomsList[index].text,
                                        borderColor: residentialController
                                                    .roomSelected.value ==
                                                index
                                            ? Colors.red
                                            : AppColors.grey,
                                        textColor: residentialController
                                                    .roomSelected.value ==
                                                index
                                            ? Colors.black54
                                            : AppColors.grey,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ))
                          :*/
                          Row(
                              children: List.generate(
                        growable: true,
                        residentialController.roomsList.length,
                        (index) {
                          return GestureDetector(
                            onTap: () {
                              residentialController.roomSelected.value = index;
                            },
                            child: Obx(
                              () => Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: ResidentialRoomsWidget(
                                  height: 35,
                                  width: residentialController
                                              .roomsList[index].text ==
                                          'Studio'
                                      ? 80
                                      : 50,
                                  text: residentialController
                                      .roomsList[index].text,
                                  borderColor: residentialController
                                              .roomSelected.value ==
                                          index
                                      ? Colors.red
                                      : AppColors.grey,
                                  textColor: residentialController
                                              .roomSelected.value ==
                                          index
                                      ? Colors.black54
                                      : AppColors.grey,
                                ),
                              ),
                            ),
                          );
                        },
                      )),
                    )),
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
                      residentialController.bathList.length,
                      (index) {
                        return GestureDetector(
                          onTap: () {
                            residentialController.bathSelected.value = index;
                          },
                          child: Obx(
                            () => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 3.0),
                              child: ResidentialRoomsWidget(
                                height: 35,
                                width: 50,
                                text:
                                    residentialController.bathList[index].text,
                                borderColor:
                                    residentialController.bathSelected.value ==
                                            index
                                        ? Colors.red
                                        : AppColors.grey,
                                textColor:
                                    residentialController.bathSelected.value ==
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
                      residentialController.descriptionController,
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
                    'Upload images of your property',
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
                            residentialController.getImage();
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
                                residentialController.imageFileList.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(
                                    File(
                                      residentialController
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
                      if (residentialController.residentialFormKey.currentState!
                          .validate()) {
                        residentialController.updatePropertyType();
                        residentialController.updateNoOfRooms();
                        residentialController.updateWash();
                        debugPrint(residentialController.propertyType.value);
                        debugPrint(residentialController.cityController.text);
                        debugPrint(residentialController.areaController.text);
                        debugPrint(
                            residentialController.sizeController.value.text);
                        debugPrint(
                            residentialController.sizeSelectController.text);
                        debugPrint(residentialController.priceController.text);
                        debugPrint(residentialController.rooms.value);
                        debugPrint(residentialController.bath.value);
                        debugPrint(
                            residentialController.descriptionController.text);
                        debugPrint(residentialController.imageFileList.length
                            .toString());

                        await residentialController
                            .uploadImage(residentialController.imageFileList);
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
            const SizedBox(height: 50)
          ],
        ),
      ),
    );
  }
}
