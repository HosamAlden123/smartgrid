import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/assets/assets.gen.dart';
import '../../../core/style/repo.dart';
import 'controller.dart';

class CompleteProfilePage extends GetView<CompleteProfileController> {
  const CompleteProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4CA9DF), Color(0xFFE48E5C)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              children: [
                Center(child: Assets.image.logo.image()),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: StyleRepo.lightBackground,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'إكمال البيانات',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: StyleRepo.lightForeground,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'أدخل بياناتك لإتمام تسجيل الحساب',
                          style: TextStyle(
                            fontSize: 13,
                            color: StyleRepo.mutedText,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildField(
                          label: 'الاسم',
                          ctrl: controller.name,
                          icon: Icons.person_outline,
                          hint: 'اسمك الكامل',
                          validator: (v) => controller.validateNotEmpty(
                              v, 'الرجاء إدخال الاسم'),
                        ),
                        const SizedBox(height: 12),
                        _buildPhoneField(),
                        const SizedBox(height: 12),
                        _buildGovernorateField(),
                        const SizedBox(height: 12),
                        _buildField(
                          label: 'المدينة',
                          ctrl: controller.city,
                          icon: Icons.location_city,
                          hint: 'مثال: دوما',
                          validator: (v) => controller.validateNotEmpty(
                              v, 'الرجاء إدخال المدينة'),
                        ),
                        const SizedBox(height: 12),
                        _buildField(
                          label: 'رقم الجهاز',
                          ctrl: controller.deviceId,
                          icon: Icons.devices,
                          hint: 'مثال: SG-025',
                          textCapitalization: TextCapitalization.characters,
                          validator: (v) => controller.validateNotEmpty(
                              v, 'الرجاء إدخال رقم الجهاز'),
                        ),
                        const SizedBox(height: 28),
                        Obx(
                          () => SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: controller.isLoading.value
                                  ? null
                                  : controller.saveAndContinue,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: StyleRepo.primary,
                                disabledBackgroundColor:
                                    StyleRepo.primary.withValues(alpha: 0.6),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: controller.isLoading.value
                                  ? const SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      'حفظ ومتابعة',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController ctrl,
    required IconData icon,
    required String hint,
    String? Function(String?)? validator,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: StyleRepo.lightForeground,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: ctrl,
          validator: validator,
          textCapitalization: textCapitalization,
          style: const TextStyle(
            fontSize: 14,
            color: StyleRepo.lightForeground,
          ),
          decoration: _dec(hint: hint, icon: icon),
        ),
      ],
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'رقم الهاتف',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: StyleRepo.lightForeground,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller.phone,
          validator: controller.validatePhone,
          keyboardType: TextInputType.phone,
          style: const TextStyle(
            fontSize: 14,
            color: StyleRepo.lightForeground,
          ),
          decoration: _dec(hint: '9xxxxxxxx', icon: Icons.phone).copyWith(
            prefixText: '+963 ',
            prefixStyle: const TextStyle(
              color: StyleRepo.lightForeground,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGovernorateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'المحافظة',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: StyleRepo.lightForeground,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller.governorateCtrl,
          readOnly: true,
          validator: (_) => controller.governorate.value.isEmpty
              ? 'الرجاء اختيار المحافظة'
              : null,
          style: const TextStyle(
            fontSize: 14,
            color: StyleRepo.lightForeground,
          ),
          decoration: _dec(
            hint: 'اختر المحافظة',
            icon: Icons.location_on,
          ).copyWith(
            suffixIcon: const Icon(
              Icons.arrow_drop_down,
              color: StyleRepo.mutedText,
            ),
          ),
          onTap: _showGovernorateSheet,
        ),
      ],
    );
  }

  InputDecoration _dec({required String hint, required IconData icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 13, color: StyleRepo.mutedText),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      prefixIcon: Icon(icon, color: StyleRepo.mutedText, size: 20),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: StyleRepo.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: StyleRepo.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: StyleRepo.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: StyleRepo.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: StyleRepo.error, width: 1.5),
      ),
    );
  }

  void _showGovernorateSheet() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: StyleRepo.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'اختر المحافظة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: StyleRepo.lightForeground,
              ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: CompleteProfileController.governorates.length,
                itemBuilder: (_, i) {
                  final gov = CompleteProfileController.governorates[i];
                  return Obx(
                    () => ListTile(
                      title: Text(gov),
                      trailing: controller.governorate.value == gov
                          ? const Icon(Icons.check, color: StyleRepo.primary)
                          : null,
                      onTap: () {
                        controller.governorate.value = gov;
                        Get.back();
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      backgroundColor: Colors.transparent,
    );
  }
}
