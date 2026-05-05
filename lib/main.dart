
import 'package:easy_localization/easy_localization.dart' show EasyLocalization;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/routes/routes.dart';
import 'core/style/style.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();


  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shop App',
      theme: AppStyle.lightTheme,
      darkTheme: AppStyle.darkTheme,
      themeMode: ThemeMode.system,
      //internationalization
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl, // إجبار الاتجاه من اليمين لليسار
          child: child!,
        );
      },
      initialRoute: AppRouting.initialRoute.name,
      getPages: AppRouting.pages,
    );
  }
}
