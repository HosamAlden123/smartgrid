import 'package:SmartGrid/core/style/repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../controller.dart';

class BuildOtpBox extends StatelessWidget {
  final int index;
  const BuildOtpBox({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OtpController>();
    final currentNode = controller.focusNodes[index];
    return SizedBox(
      height: 56,
      child: TextFormField(
        controller: controller.otpControllers[index],
        focusNode: currentNode,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        cursorColor: StyleRepo.primary,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: StyleRepo.primary,
        ),
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(1),
        ],
        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: StyleRepo.grey, width: 1.2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: StyleRepo.primary, width: 1.8),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < 5) {
              FocusScope.of(context).requestFocus(
                controller.focusNodes[index + 1],
              );
            } else {
              controller.focusNodes[index].unfocus();
            }
          } else {
            if (index > 0) {
              FocusScope.of(context).requestFocus(
                controller.focusNodes[index - 1],
              );
            }
          }
        },
      ),
    );
  }
}