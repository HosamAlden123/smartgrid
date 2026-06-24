import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../../../core/style/repo.dart';
import '../controller.dart';

class ButtonVerify extends StatelessWidget {
  const ButtonVerify({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OtpController>();
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: Obx(() => ElevatedButton(
        onPressed:
        controller.isLoading.value ? null : controller.verifyOtp,
        style: ElevatedButton.styleFrom(
          backgroundColor: StyleRepo.primary,
          disabledBackgroundColor: StyleRepo.primary.withOpacity(0.6),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: controller.isLoading.value
            ? const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2.4,
            valueColor:
            AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              "تأكيد",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.verified_user_rounded, size: 20),

          ],
        ),
      )),
    );
  }
  }

