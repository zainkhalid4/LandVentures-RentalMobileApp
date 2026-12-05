import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';

class CustomDropDownWidget extends StatelessWidget {
  final String value;
  final List list;
  final double? radius;
  final void Function(String?)? onChange;
  final Widget? prefixIcon;
  final TextStyle? style;

  const CustomDropDownWidget({
    Key? key,
    required this.value,
    required this.list,
    this.onChange,
    this.radius = 10.0,
    this.prefixIcon,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: ButtonTheme(
        alignedDropdown: true,
        child: DropdownButtonFormField(
          isExpanded: true,
          borderRadius: BorderRadius.circular(15),
          decoration: InputDecoration(
            fillColor: AppColors.lightGrey,
            filled: true,
            contentPadding: EdgeInsets.zero,
            disabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.darkBlue,
                ),
                borderRadius: BorderRadius.circular(15)),
            enabled: false,
            prefixIconConstraints:
                const BoxConstraints(maxHeight: 20, maxWidth: 70),
            prefixIcon: prefixIcon,
          ),
          hint: Text(
            value,
            style: const TextStyle(
              color: AppColors.grey,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          isDense: true,
          menuMaxHeight: 200,
          items: list.map((value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: const TextStyle(
                  // color: AppColors.seaBlue,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
          onChanged: onChange,
          icon: const Padding(
            padding: EdgeInsets.only(right: 8.0),
            child: Icon(
              Icons.keyboard_arrow_down_outlined,
              size: 26,
              color: AppColors.darkBlue,
            ),
          ),
        ),
      ),
    );
  }
}
