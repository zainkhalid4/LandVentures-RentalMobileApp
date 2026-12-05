import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/views/clientSide/client_bottom_nav_bar/client_bottom_nav_bar_controller/client_bottom_nav_bar_controller.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class ClientBottomNavigationBar extends StatelessWidget {
  ClientBottomNavigationBar({Key? key}) : super(key: key);
  final clientBottomNavController = Get.put(ClientBottomNavigationBarController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true,
        body: Obx(() {
          return ClientBottomNavigationBarController.bottomList
              .elementAt(clientBottomNavController.clientNavIndex.value);
        }),
        bottomNavigationBar: Obx(
              () => ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15)),
            child: SalomonBottomBar(
              itemShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(140)),
              selectedItemColor: Colors.white,
              selectedColorOpacity: 0,
              backgroundColor: AppColors.darkBlue,
              unselectedItemColor: AppColors.grey,
              currentIndex: clientBottomNavController.clientNavIndex.value,
              onTap: (value) {
                clientBottomNavController.clientNavIndex.value = value;
              },
              items: [
                /// Home
                SalomonBottomBarItem(
                  icon: const Icon(Icons.home_outlined),
                  title: const Text(
                    "Home",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                /// Find Rentals
                SalomonBottomBarItem(
                  icon: const Icon(Icons.real_estate_agent_outlined),
                  title: const Text(
                    "Property",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                /// Favourites
                SalomonBottomBarItem(
                  icon: const Icon(Icons.favorite_border),
                  title: const Text(
                    "Favourites",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                SalomonBottomBarItem(
                  icon: const Icon(Icons.person_outlined),
                  title: const Text(
                    "Profile",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
