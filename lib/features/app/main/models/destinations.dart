
import '../../../../core/assets/assets.gen.dart';

enum HomeDestination {
  home1,
  analytics ,
  devices,
  settings,
  notifications,
  ;

  SvgGenImage get icon => switch (this) {
    home1 => Assets.icons.home1,
    analytics => Assets.icons.analytics,
    notifications => Assets.icons.notifications,
    devices => Assets.icons.devices,
    settings => Assets.icons.settings,
  };
  String get label => switch (this) {
    home1 => 'الرئيسية',
    analytics => 'التحليلات',
    notifications => 'الإشعارات',
    devices => 'االأجهزة',
    settings => 'الأعدادات',
  };
}
