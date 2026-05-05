import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';


import '../../../core/assets/assets.gen.dart';
import '../../../core/routes/routes.dart';
import '../../../core/style/repo.dart';
import '../../../core/widgets/buttons/elevated_button.dart';
import '../../../core/widgets/buttons/text_fild.dart';

class LoginPage extends StatelessWidget {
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
                        TextField(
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
                      CustomDropdown<String>(
                        hintText: 'اختر المحافظة',
                        items: const [
                          'دمشق',
                          'حلب',
                          'حمص',
                          'حماة',
                          'اللاذقية',
                          'طرطوس',
                          'دير الزور',
                          'الرقة',
                          'السويداء',
                        ],
                        onChanged: (value) {
                          print(value);
                        },

                        decoration: CustomDropdownDecoration(
                           prefixIcon: Icon(Icons.location_on,color: StyleRepo.grey,),
                          closedBorderRadius: BorderRadius.circular(25),

                          expandedBorderRadius: BorderRadius.circular(20),

                          closedFillColor: Colors.white,

                          expandedFillColor: Colors.white,

                          hintStyle: TextStyle(
                            color: StyleRepo.grey,
                            fontSize: 14,
                          ),

                          headerStyle: TextStyle(
                            color: StyleRepo.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),

                          listItemStyle: TextStyle(
                            color: StyleRepo.black,
                            fontSize: 14,
                          ),

                          closedBorder: Border.all(
                            color: Colors.grey.shade400,
                          ),

                          expandedBorder: Border.all(
                            color: StyleRepo.primary,
                          ),
                        ),
                      ),
                      Gap(10),
                      Text("اسم المدينة",
                        style: TextStyle(color: StyleRepo.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                      ),
                      Gap(6),
                      TextField(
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
                              Get.offAllNamed(Pages.home.value);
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
              )
            ]
          ),
        ),
      ),
    );
  }
}
