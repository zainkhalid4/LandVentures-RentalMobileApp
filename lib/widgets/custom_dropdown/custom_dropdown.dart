import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    Key? key,
    required this.dropDownController,
    required this.dropDownList,
    required this.hintText,
  }) : super(key: key);
  final List<String> dropDownList;
  final TextEditingController dropDownController;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return CustomDropdown(
      hintText: hintText,
      fillColor: AppColors.lightGrey,
      borderSide: const BorderSide(color: AppColors.darkBlue),
      borderRadius: BorderRadius.circular(15),
      hintStyle: const TextStyle(
        color: AppColors.grey,
        fontWeight: FontWeight.w500,
        fontSize: 13,
      ),
      selectedStyle: const TextStyle(color: AppColors.seaBlue),
      items: dropDownList,
      controller: dropDownController,
      // excludeSelected: true,
    );
  }
}
