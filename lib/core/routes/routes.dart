import 'package:get/get.dart';

import '../../features/analttics/index.dart';
import '../../features/app/main/index.dart';
import '../../features/app/splash/binding.dart';
import '../../features/app/splash/index.dart';
import '../../features/auth/complete_profile/binding.dart';
import '../../features/auth/complete_profile/index.dart';
import '../../features/auth/login/binding_login_page.dart';
import '../../features/auth/login/index.dart';
import '../../features/device_setup/index.dart';
import '../../features/divices/index.dart';
import '../../features/profile/index.dart';

abstract class AppRouting {
  static GetPage initialRoute = GetPage(
    name: "/",
    page: () => SplashPage(),
    binding: SplashBinding(),
  );

  static List<GetPage> pages = [
    initialRoute,
    ...Pages.values.map((page) => page.getPage),
  ];
}

enum Pages {
  deviceSetup,
  login,
  home,
  analytics,
  devices,
  profile,
  completeProfile;

  String get value => "/$name";

  GetPage get getPage => switch (this) {
        login => GetPage(
            name: value,
            page: () => const LoginPage(),
            binding: BindingLoginPage(),
          ),
        home => GetPage(name: value, page: () => MainPage()),
        analytics => GetPage(name: value, page: () => AnalyticsPage()),
        devices => GetPage(name: value, page: () => DevicesPage()),
        profile => GetPage(name: value, page: () => SettingsPage()),
        completeProfile => GetPage(
            name: value,
            page: () => const CompleteProfilePage(),
            binding: CompleteProfileBinding(),
          ),
        deviceSetup =>
          GetPage(name: value, page: () => DeviceSetupPage()),
      };
}
