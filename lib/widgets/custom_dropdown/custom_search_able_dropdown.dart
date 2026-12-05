import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';

class CustomSearchableDropDown extends StatelessWidget {
  const CustomSearchableDropDown({
    Key? key,
    required this.controller,
    required this.list,
    this.onChange,
    required this.hintText,
  }) : super(key: key);
  final TextEditingController controller;
  final List<String> list;
  final void Function(String?)? onChange;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return CustomDropdown.search(
      hintText: hintText,
      onChanged: onChange,
      hintStyle: const TextStyle(
        color: AppColors.grey,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      fillColor: AppColors.lightGrey,
      selectedStyle: const TextStyle(
        color: AppColors.seaBlue,
      ),
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(
        color: AppColors.darkBlue,
      ),
      controller: controller,
      items: list,
    );
  }
}
