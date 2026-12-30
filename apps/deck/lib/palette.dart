import 'package:material_ui/material_ui.dart';

abstract final class Palette {
  static const background = Color(0xFF0E1726);
  static const panel = Color(0xFF18243A);
  static const border = Color(0xFF2C3D5C);
  static const text = Color(0xFFF1F5FB);
  static const muted = Color(0xFFA6B5CC);
  static const accent = Color(0xFF54C5F8);
  static const aside = Color(0xFFFFC566);
  static const success = Color(0xFF7EE2A8);
}

/// Schriftgrößen für eine Folie mit 1920 x 1080.
abstract final class Styles {
  static const title = TextStyle(
    fontFamily: 'Inter',
    fontSize: 68,
    height: 1.15,
    fontWeight: FontWeight.w700,
    color: Palette.text,
  );
  static const body = TextStyle(
    fontFamily: 'Inter',
    fontSize: 42,
    height: 1.35,
    color: Palette.text,
  );
  static const small = TextStyle(
    fontFamily: 'Inter',
    fontSize: 32,
    height: 1.4,
    color: Palette.muted,
  );
  static const code = TextStyle(
    fontFamily: 'JetBrainsMono',
    fontSize: 33,
    height: 1.45,
    color: Palette.text, // Ohne Ligaturen, damit -- und -> lesbar bleiben.
    fontFeatures: [FontFeature.disable('calt')],
  );
  static const directory = TextStyle(
    fontFamily: 'JetBrainsMono',
    fontSize: 30,
    height: 1.45,
    color: Palette.text, // Ohne Ligaturen, damit -- und -> lesbar bleiben.
    fontFeatures: [FontFeature.disable('calt')],
  );
}
