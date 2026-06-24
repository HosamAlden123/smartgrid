import 'package:get/get.dart';

abstract class Validator {
  static String? notNull(dynamic value) {
    if (value == null || (value is String && value.trim().isEmpty)) {
      //TODO - translate

      return "This Field is Required";
    }
    return null;
  }

  static String? validateEmail(String? value) {
    String? error = notNull(value);
    if (error != null) return error;

    if (!GetUtils.isEmail(value!)) {
      //TODO - translate
      return "Invalid email address";
    }
    return null;
  }
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Name is required';
    if (value.trim().length < 2) return 'Name is too short';
    return null;
  }

  static String? validatePhoneNumber(String? value) {
    String? error = notNull(value);
    if (error != null) return 'رقم الهاتف مطلوب';

    // Remove any spaces or special characters
    String cleanNumber = value!.replaceAll(RegExp(r'[^\d]'), '');

    // Check if it's exactly 10 digits
    if (cleanNumber.length != 10) {
      return 'رقم الهاتف يجب أن يكون 10 أرقام';
    }

    // Check if it starts with 09
    if (!cleanNumber.startsWith('09')) {
      return 'رقم الهاتف يجب أن يبدأ بـ 09';
    }

    // Check if it's all digits
    if (!RegExp(r'^[0-9]+$').hasMatch(cleanNumber)) {
      return 'رقم الهاتف يجب أن يحتوي على أرقام فقط';
    }

    return null;
  }

  static String? validateGovernorate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'يرجى اختيار المحافظة';
    }
    return null;
  }
}
