import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';

class BrowsePropertyWidget extends StatelessWidget {
  const BrowsePropertyWidget({
    Key? key,
    required this.sizeText,
    required this.nameText,
  }) : super(key: key);
  final String sizeText;
  final String nameText;

  @override
  Widget build(BuildContext context) {
    return Flexible( // Wrap with Flexible
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        // Remove explicit height and width
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(7),
          shape: BoxShape.rectangle,
          border: Border.all(color: AppColors.grey),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(sizeText),
            const SizedBox(height: 2),
            Text(
              nameText,
              style: const TextStyle(color: AppColors.grey, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}