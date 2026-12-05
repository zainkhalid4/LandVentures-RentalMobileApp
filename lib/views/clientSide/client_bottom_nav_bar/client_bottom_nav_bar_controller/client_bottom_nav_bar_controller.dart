import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/views/clientSide/client_home_page/client_home_page.dart';
import 'package:landabout/views/clientSide/client_profile/cilent_edit_profile.dart';
import 'package:landabout/views/favorites/favorites.dart';
import 'package:landabout/views/view_ads/view_all_ads.dart';

class ClientBottomNavigationBarController extends GetxController {
  final clientNavIndex = 0.obs;
  static List<Widget> bottomList = <Widget>[
    const ClientHomePage(),
    ViewAllAds(),
    Favorites(),
    ClientEditProfile(),
  ].obs;
}




