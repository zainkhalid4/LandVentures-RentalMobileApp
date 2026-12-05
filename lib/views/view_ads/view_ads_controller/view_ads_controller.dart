import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ViewAdsController extends GetxController {
  final startPriceController = TextEditingController();
  final endPriceController = TextEditingController().obs;
  var propertyTypeVal = ''.obs;
  var isFilterApplied = false.obs;
  var isSelected = 0.obs;
  List<String> propertyType = [
    "House",
    "Flat",
    "Upper Portion",
    "Lower Portion",
    "Annexe",
    "Shop",
    "Office",
    "Warehouse",
    "Gym",
    "Building",
  ];
}
