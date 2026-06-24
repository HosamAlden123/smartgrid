
import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../../../core/style/repo.dart';
import '../controller.dart';

class BuildResendCode extends StatelessWidget {
  const BuildResendCode({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OtpController>();
    return Obx(() {
      final canResend = controller.secondsRemaining.value <= 0;
      if (canResend) {
        return TextButton.icon(
          onPressed: controller.resendCode,
          icon: const Icon(Icons.refresh_rounded, color: StyleRepo.primary, size: 18),
          label: const Text(
            "Resend Code",
            style: TextStyle(
              color: StyleRepo.primary,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        );
      }
      return RichText(
        text: TextSpan(
          style: const TextStyle(
            fontSize: 14,
            color: StyleRepo.grey,
          ),
          children: [
            const TextSpan(text: "Resend code in "),
            TextSpan(
              text: controller.formattedTimer,
              style: const TextStyle(
                color: StyleRepo.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      );
    });

  }
}
