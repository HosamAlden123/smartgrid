import 'package:flutter/material.dart';

abstract class StyleRepo {
  static const green = Color(0xFF53B175);

  static const white = Colors.white;
  static const black = Colors.black;
  static const grey = Colors.grey;
  // 🌅 Light Mode
  static const lightBackground = Color(0xFFE5EFFA);
  static const lightForeground = Color(0xFF1F2A44);
  static const lightCard = Color(0xFFFFFFFF);

  static const primary = Color(0xFF3FB3E8);
  static const primaryGlow = Color(0xFF6FC9EC);
  static const accent = Color(0xFFF1A03A);

  static const secondary = Color(0xFFEBF2F8);
  static const muted = Color(0xFFEDF1F5);
  static const mutedText = Color(0xFF6A7488);

  static const success = Color(0xFF2EB57A);
  static const warning = Color(0xFFE8B445);
  static const error = Color(0xFFE04A2B);

  static const border = Color(0xFFDDE5EC);

  // 🌙 Dark Mode
  static const darkBackground = Color(0xFF171E2E);
  static const darkForeground = Color(0xFFF1F4F8);
  static const darkCard = Color(0xFF1F2738);

  static const darkPrimary = Color(0xFF5BC0EC);
  static const darkAccent = Color(0xFFF8B04A);

  static const darkSuccess = Color(0xFF43C68A);
  static const darkWarning = Color(0xFFF2C055);
  static const darkError = Color(0xFFEE6244);
}
