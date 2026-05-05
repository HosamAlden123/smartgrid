import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../../core/assets/assets.gen.dart';
import '../../../core/style/repo.dart';
import 'controller.dart';

class SplashPage extends  StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashPageController());
    return Scaffold(
      backgroundColor:StyleRepo.lightBackground,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 175),
            child: Center(
              child: TweenAnimationBuilder(
                duration: Duration(seconds: 2),
                tween: Tween<double>(begin: 0.4, end: 1.3),
                builder: (context, double scale, child) {
                  return Transform.scale(scale: scale, child: child);
                },
                child: Assets.image.logo.image(),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
