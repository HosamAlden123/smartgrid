import '../routes/routes.dart';

enum Roles {
  registeredUser,
  unregisteredUser,
  guest;

  /// Roles.regesteredUser.value
  String get value => switch (this) {
    registeredUser => "registered_user",
    unregisteredUser => "unregistered_user",
    guest => "guest",
  };

  /// Roles.fromString("regi..")
  static Roles fromString(String? s) => switch (s) {
    'registered_user' => registeredUser,
    null || 'unregistered_user' => unregisteredUser,
    'guest' => guest,
    _ => throw 'undefined role',
  };

  Pages get landingPage => switch (this) {
    unregisteredUser => Pages.login,
    registeredUser => Pages.home,
    guest => Pages.home,
  };
}
