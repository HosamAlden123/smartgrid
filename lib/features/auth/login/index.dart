import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../core/assets/assets.gen.dart';
import '../../../core/routes/routes.dart';
import '../../../core/style/repo.dart';
import '../../../core/utils/validator.dart';
import '../../../core/widgets/buttons/elevated_button.dart';
import 'controller.dart';


class LoginPage extends GetView<LoginPageController> {
  const LoginPage({super.key});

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
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                child: Center(
                  child: Assets.image.logo.image(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Container(
                  padding: EdgeInsets.all(10),
                  width: Get.width * 0.95,
                  height: Get.height * 0.75,
                  decoration: BoxDecoration(
                    color: StyleRepo.lightBackground,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("تسجيل الدخول ",
                        style: TextStyle(color: StyleRepo.black,
                            fontFamily: 'Cairo',
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      Gap(13),
                      Text("اسم المستخدم",
                        style: TextStyle(color: StyleRepo.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w500),
                      ),
                        Gap(6),
                        TextFormField(
                          controller: controller.name,
                          validator: controller.validateNameField,
                          style: TextStyle(
                            fontSize: 12,
                            color: StyleRepo.black
                          ),
                          maxLines: 2,
                          decoration: InputDecoration(
                            hintText: 'مثال:حسام',
                            hintStyle: TextStyle(
                              fontSize: 12,
                              color: StyleRepo.grey.shade400
                            ),
                            contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                            fillColor: StyleRepo.grey.shade50,
                            prefixIcon: Icon(Icons.person_2_outlined,color: StyleRepo.grey,),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                color: StyleRepo.white
                              )
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                                borderSide: BorderSide(
                                    color: StyleRepo.grey.shade300
                                )
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                                borderSide: BorderSide(
                                    color: StyleRepo.grey.shade300
                                )
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                                borderSide: BorderSide(
                                    color: StyleRepo.grey.shade300
                                )
                            ),
                          ),
                        ),
                        Gap(10),
                      Text(" رقم الهاتف",
                        style: TextStyle(color: StyleRepo.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w500),
                      ),
                        Gap(6),
                        TextFormField(
                          controller: controller.phone,
                          validator: controller.validatePhoneField,
                          keyboardType: TextInputType.phone,
                          style: TextStyle(
                              fontSize: 12,
                              color: StyleRepo.black
                          ),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                            hintText: "09xxxxxxxx",
                            hintStyle: TextStyle(
                              fontSize: 12,
                              color: StyleRepo.grey.shade400
                            ),
                            fillColor: StyleRepo.grey.shade50,
                            prefixIcon: Icon(Icons.phone,color: StyleRepo.grey,),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                                borderSide: BorderSide(
                                    color: StyleRepo.grey.shade300
                                )
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                                borderSide: BorderSide(
                                    color: StyleRepo.grey.shade300
                                )
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                                borderSide: BorderSide(
                                    color: StyleRepo.grey.shade300
                                )
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                                borderSide: BorderSide(
                                    color: StyleRepo.grey.shade300
                                )
                            ),
                          ),
                        ),
                      Gap(10),
                      Text("المحافظة",
                        style: TextStyle(color: StyleRepo.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                      ),
                      Gap(6),
                      TextFormField(
                        controller: controller.governorate,
                        validator: controller.validateGovernorateField,
                        readOnly: true,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                          hintText: 'اختر المحافظة',
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: StyleRepo.grey.shade400
                          ),
                          fillColor: StyleRepo.grey.shade50,
                          prefixIcon: Icon(Icons.location_on,color: StyleRepo.grey,),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                  color: StyleRepo.grey.shade300
                              )
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                  color: StyleRepo.grey.shade300
                              )
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                  color: StyleRepo.grey.shade300
                              )
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                  color: StyleRepo.grey.shade300
                              )
                          ),
                          suffixIcon: Icon(Icons.arrow_drop_down,color: StyleRepo.grey,),
                        ),
                        onTap: () {
                          _showGovernorateDialog(context);
                        },
                      ),
                      Gap(10),
                      Text("اسم المدينة",
                        style: TextStyle(color: StyleRepo.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                      ),
                      Gap(6),
                      TextFormField(
                        controller: controller.city,
                        validator: controller.validateNameField,
                        style: TextStyle(
                            fontSize: 12,
                            color: StyleRepo.black
                        ),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                          hintText: "مثال : دوما",
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: StyleRepo.grey.shade400
                          ),
                          fillColor: StyleRepo.grey.shade50,
                          prefixIcon: Icon(Icons.location_city,color:  StyleRepo.grey,),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                  color: StyleRepo.grey.shade300
                              )
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                  color: StyleRepo.grey.shade300
                              )
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                  color: StyleRepo.grey.shade300
                              )
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                  color: StyleRepo.grey.shade300
                              )
                          ),
                        ),
                      ),
                      Gap(30),
                      Center(
                        child: AppElevatedButton(
                            onPressed: (){
                              if (controller.formKey.currentState!.validate()) {
                                Get.offAllNamed(Pages.otp.value);
                              }
                            },
                             style: ButtonStyle(
                               padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 75,vertical: 10)),

                             ),
                            child: Text("تسجيل الدخول ",style: TextStyle(color: StyleRepo.white),),

                        ),
                      )
                    ],
                    ),
                  ),
                ),
              )
            ]
          ),
        ),
      ),
    );
  }

  void _showGovernorateDialog(BuildContext context) {
    final governorates = const [
      'دمشق',
      'حلب',
      'حمص',
      'حماة',
      'اللاذقية',
      'طرطوس',
      'دير الزور',
      'الرقة',
      'السويداء',
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('اختر المحافظة'),
        content: SizedBox(
          width: double.minPositive,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: governorates.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(governorates[index]),
                onTap: () {
                  controller.governorate.text = governorates[index];
                  Navigator.of(context).pop();
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
