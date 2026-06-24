import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  final RxInt secondsRemaining = 60.obs;
  final RxString otpCode = "".obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = "".obs;

  String phoneNumber = "";

  final List<TextEditingController> otpControllers =
  List.generate(6, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    for (int i = 0; i < 6; i++) {
      otpControllers[i].addListener(() {
        _handleOtpNavigation(i);
      });
    }

    final args = Get.arguments;
    if (args is Map && args['phoneNumber'] != null) {
      phoneNumber = args['phoneNumber'].toString();
    } else if (args is String) {
      phoneNumber = args;
    } else {
      phoneNumber = "+963 9XX XXX XXX";
    }

    _startTimer();
  }

  void _handleOtpNavigation(int index) {
    String text = otpControllers[index].text;

    if (text.length == 1) {
      if (index < 5) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    }


    _updateOtpCode();
  }

  void onDigitChanged(int index, String value) {
    if (value.isNotEmpty) {
      if (index < 5) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    }
    else if (value.isEmpty) {
      if (index > 0) {
        focusNodes[index - 1].requestFocus();
      }
    }

    String currentCode = "";
    for (var controller in otpControllers) {
      currentCode += controller.text;
    }
    otpCode.value = currentCode;

    if (otpCode.value.length == 6) {
      verifyOtp();
    }
  }

  void _updateOtpCode() {
    String currentCode = "";
    for (var controller in otpControllers) {
      currentCode += controller.text;
    }
    otpCode.value = currentCode;

    if (otpCode.value.length == 6) {
      verifyOtp();
    }
  }

  void _startTimer() {
    _timer?.cancel();
    secondsRemaining.value = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value <= 0) {
        timer.cancel();
      } else {
        secondsRemaining.value--;
      }
    });
  }

  String get formattedTimer {
    final m = (secondsRemaining.value ~/ 60).toString().padLeft(2, '0');
    final s = (secondsRemaining.value % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  void resendCode() {
    if (secondsRemaining.value > 0) return;
    for (final c in otpControllers) {
      c.clear();
    }
    otpCode.value = "";
    errorMessage.value = "";
    focusNodes.first.requestFocus();
    _startTimer();
  }

  Future<void> verifyOtp() async {
    if (otpCode.value.length < 6) {
      errorMessage.value = "الرجاء إدخال رمز التحقق كاملاً المكون من 6 أرقام.";
      return;
    }
    isLoading.value = true;
    errorMessage.value = "";
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
    Get.offAllNamed('/home');
  }

  @override
  void onClose() {
    _timer?.cancel();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
    super.onClose();
  }
}