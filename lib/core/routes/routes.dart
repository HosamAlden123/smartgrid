import 'package:SmartGrid/features/analttics/index.dart';
import 'package:get/get.dart';


import '../../features/app/main/index.dart';

import '../../features/app/splash/index.dart';

import '../../features/auth/login/index.dart';
import '../../features/divices/index.dart';
import '../../features/profile/index.dart';

abstract class AppRouting {
    static GetPage initialRoute = GetPage(name: "/", page: () => SplashPage(),
    );

  static List<GetPage> pages = [
    initialRoute,
    ...Pages.values.map((page) => page.getPage),
  ];
}

enum Pages {
  login,
  home,
   analytics ,
   devices,
   profile,


  ;

  String get value => "/$name";

  GetPage get getPage => switch (this) {
    login => GetPage(name: value, page: () => LoginPage()),
    home => GetPage(name: value, page: () => MainPage()),
      analytics => GetPage(name: value ,page:()=> AnalyticsPage(),),
       devices => GetPage(name: value ,page:()=> DevicesPage()),
       profile => GetPage(name: value ,page:()=> SettingsPage()),
  };
}
