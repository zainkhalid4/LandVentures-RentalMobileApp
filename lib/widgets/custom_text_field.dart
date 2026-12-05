import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';

class CustomTextField extends StatelessWidget {
  String? hintText;
  String? labelText;

  TextInputType? keyboardType;
  TextEditingController? textEditingController;
  double borderRadius;
  Widget? prefixIcon;
  Widget? suffixIcon;
  bool? obscureText;
  bool? filled;
  Color? fillColor;
  void  Function(String)? onChanged;
  // String? fontFamily;
  String? Function(String?)? onValidate;
  int? maxLines;
  bool enabled;

  // Color? hintColor;
  // double? hintFontSize;
  // bool? isShadowColor;
  FontWeight? hintFontWeight;

  CustomTextField({
    Key? key,
    this.onChanged,
    this.hintText,
    // this.fontFamily = "Prompt",
    this.labelText,
    required this.textEditingController,
    this.filled = true,
    this.hintFontWeight = FontWeight.w500,
    // this.isShadowColor = true,
    required this.fillColor,
    // this.hintFontSize = 16,
    this.prefixIcon,
    this.suffixIcon,
    // this.hintColor = AppColors.grey,
    this.enabled = true,
    this.borderRadius = 15,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.onValidate,
    this.maxLines = 1,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      cursorColor: AppColors.grey,
      enabled: enabled,
      maxLines: maxLines,
      controller: textEditingController,
      keyboardType: keyboardType,
      obscureText: obscureText!,
      style: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 14,
        // fontFamily: fontFamily,
      ),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        hintText: hintText,
        labelStyle: const TextStyle(color: AppColors.grey, fontSize: 14),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.seaBlue),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        labelText: labelText,
        floatingLabelStyle: const TextStyle(
          height: 4,
          color: AppColors.grey,
        ),
        // errorStyle: const TextStyle(
        //     color: Colors.red, fontSize: 12, fontWeight: FontWeight.w500),
        hintStyle: TextStyle(
          fontWeight: hintFontWeight, color: AppColors.grey, fontSize: 13,
          // fontSize: hintFontSize,
          // fontFamily: fontFamily,
          // color: hintColor,
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        filled: filled,
        fillColor: fillColor,
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.seaBlue),
          borderRadius: BorderRadius.circular(
            borderRadius,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.seaBlue),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.seaBlue),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.seaBlue),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      validator: onValidate,
    );
  }
}
