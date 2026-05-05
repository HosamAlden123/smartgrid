import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/config/app_builder.dart';


class MyProfilePage extends StatelessWidget {
  const MyProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () {
            Get.find<AppBuilder>().logout();
          },
          //TODO - translation
          child: Text("logout"),
        ),
        ElevatedButton(
          onPressed: () {
            context.setLocale(Locale("ar"));
            Get.updateLocale(Locale("ar"));
          },
          child: Text("عربي"),
        ),
        ElevatedButton(
          onPressed: () {
            context.setLocale(Locale("en"));
            Get.updateLocale(Locale("en"));
          },
          child: Text("English"),
        ),
      ],
    );
  }
}
