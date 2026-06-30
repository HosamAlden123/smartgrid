import 'package:flutter/material.dart';

import 'package:get/get.dart';
import '../../../../core/style/repo.dart';
import '../../../../core/widgets/media/svg_icon.dart';
import '../controller.dart';
import '../models/destinations.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainPageController>();
    return Obx(
      () => BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        showSelectedLabels: true,
        backgroundColor: Theme.of(context).cardColor,
        selectedItemColor: Theme.of(context).primaryColor,
        onTap: (index) =>
            controller.destination.value = HomeDestination.values[index],
        currentIndex: controller.destination.value.index,
        items: HomeDestination.values.map((destination) {
          return BottomNavigationBarItem(
            icon: SvgIcon(icon: destination.icon,color: StyleRepo.primary,),
            label: destination.label,
          );
        }).toList(),
      ),
    );
  }
}
