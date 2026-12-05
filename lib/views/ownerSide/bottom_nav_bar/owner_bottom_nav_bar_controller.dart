import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/views/clientSide/browse_property/browse_property.dart';
import 'package:landabout/views/favorites/favorites.dart';
import 'package:landabout/views/ownerSide/owner_home_page/owner_home_page.dart';
import 'package:landabout/views/ownerSide/owner_profile/owner_profile.dart';
import 'package:landabout/views/view_ads/view_all_ads.dart';



class OwnerBottomNavigationBarController extends GetxController {
  final ownerNavIndex = 0.obs;
  static List<Widget> bottomList = <Widget>[
    const OwnerHomePage(),
    ViewAllAds(),
    Favorites(),
     OwnerProfile(),
  ].obs;
}
