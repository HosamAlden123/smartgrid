import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'core/biniding/binding.dart';
import 'core/routes/routes.dart';
import 'core/style/style.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );//
  await GetStorage.init();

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
      initialBinding: InitialBinding(),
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
