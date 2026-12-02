import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';
import 'package:my_app/configs/colors.dart';
import 'package:my_app/controllers/homecontroller.dart';
import 'package:my_app/dashboard.dart';
import 'package:my_app/products.dart';
import 'package:my_app/orders.dart';
import 'package:my_app/profiles.dart';

Homecontroller homecontroller = Get.put(Homecontroller());

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const Dashboard(),
      const Products(),
      const Orders(),
      const Profiles(),
    ];

    return Obx(
      () => Scaffold(
        body: screens[homecontroller.selectedindex.value],
        bottomNavigationBar: MoltenBottomNavigationBar(
          selectedIndex: homecontroller.selectedindex.value,
          onTabChange: (clickedIndex) {
            homecontroller.setselected(clickedIndex);
          },
          barColor: primarycolor,
          domeCircleColor: accentGold,
          tabs: [
            MoltenTab(icon: const Icon(Icons.diamond_outlined, color: Colors.white)),
            MoltenTab(icon: const Icon(Icons.watch_outlined, color: Colors.white)),
            MoltenTab(icon: const Icon(Icons.receipt_long_outlined, color: Colors.white)),
            MoltenTab(icon: const Icon(Icons.person_outline, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}