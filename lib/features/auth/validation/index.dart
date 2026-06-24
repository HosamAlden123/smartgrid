import 'package:SmartGrid/features/auth/validation/widget/build_otp_box.dart';
import 'package:SmartGrid/features/auth/validation/widget/build_resend_code.dart';
import 'package:SmartGrid/features/auth/validation/widget/buton_verify.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../core/assets/assets.gen.dart';
import '../../../core/style/repo.dart';
import 'controller.dart';

class OtpPage extends GetView<OtpController> {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF4CA9DF),
            Color(0xFFE48E5C),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Assets.image.logo.image(),
              Gap(10),
              // const Text(
              //   "Smart Grid",
              //   style: TextStyle(
              //     fontSize: 22,
              //     fontWeight: FontWeight.w700,
              //     color: StyleRepo.primary,
              //     letterSpacing: 0.3,
              //   ),
              // ),
              const Text(
                "رمز التحقق",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: StyleRepo.white,
                ),
              ),
              Gap(12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      fontSize: 14,
                      color: StyleRepo.white,
                      height: 1.5,
                    ),
                    children: [
                      const TextSpan(
                          text:
                          "أدخل الرمز المكوّن من 6 أرقام الذي أرسلناه إلى هاتفك.\n"),
                      TextSpan(
                        text: controller.phoneNumber,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: StyleRepo.white,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Gap(40),
              _buildOtpFields(),
              Gap(16),
              Obx(() =>
              controller.errorMessage.value.isEmpty
                  ? const SizedBox.shrink()
                  : Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  controller.errorMessage.value,
                  style: const TextStyle(
                    color: Color(0xFFDC2626),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )),
              Gap(28),
              ButtonVerify(),
              Gap(24),
              BuildResendCode(),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildOtpFields() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(6, (i) => Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: BuildOtpBox(index: i),
          ),
        )),
      ),
    );
  }
}
