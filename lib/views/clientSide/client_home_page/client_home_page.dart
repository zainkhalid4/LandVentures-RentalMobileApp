import 'package:flutter/material.dart';
import 'package:landabout/views/clientSide/browse_property/browse_property.dart';
import 'package:landabout/widgets/custom_buttons.dart';
import 'package:get/get.dart';

class ClientHomePage extends StatelessWidget {
  const ClientHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset(
                'assets/images/home_image.jpg',
                height: Get.height * 0.25,
                fit: BoxFit.fill,
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20),
              child: ListView(
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Find The Best Property For Rent.',
                      style: TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.w900,
                        fontSize: 30,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    height: 20
                  ),
                  const Divider(
                    color: Colors.black,
                  ),
                  const SizedBox(
                    height: 15
                  ),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Image.asset(
                            'assets/images/renthouseimage.png',
                            height: 90,
                          ),
                          const SizedBox(
                            width: 150,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  'View a property',
                                  style: TextStyle(
                                    color: Colors.black54,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 20,
                                  ),
                                ),
                                Text(
                                  'Live where you can love',
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 30
                      ),
                      SizedBox(
                        height: 45,
                        width: 250,
                        child: CustomButtons(
                          isBorder: true,
                          textColor: Colors.black,
                          backgroundColor: Colors.white,
                          onPressed: () {
                            Get.to(() => BrowseProperty());
                          },
                          text: 'Find Rentals',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15
                  ),
                  const Divider(
                    color: Colors.black
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
