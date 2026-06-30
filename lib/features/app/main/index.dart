import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../analttics/index.dart';

import '../../divices/index.dart';
import '../../profile/index.dart';
import '../home/index.dart';
import 'controller.dart';
import 'models/destinations.dart';
import 'widgets/nav_bar.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MainPageController());
    return Scaffold(
      bottomNavigationBar: BottomNavBar(),
      body: Obx(
        () => switch (controller.destination.value) {
          HomeDestination.home1 => HomePage(),
          HomeDestination.analytics => AnalyticsPage(),
           HomeDestination.devices => DevicesPage(),
          HomeDestination.settings => SettingsPage(),
          _ => Container(color: Colors.green),
        },
      ),
    );
  }
}
