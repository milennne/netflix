import 'package:flutter/material.dart';

class NetflixColors {
  static const Color red = Color(0xFFE50914);
  static const Color black = Color(0xFF000000);
  static const Color darkBg = Color(0xFF141414);
  static const Color cardBg = Color(0xFF2D2D2D);
  static const Color cardBgDark = Color(0xFF1A1A2E);
  static const Color white = Colors.white;
  static const Color grey = Color(0xFF757575);
  static const Color lightGrey = Color(0xFFB3B3B3);
  static const Color divider = Color(0xFF404040);
}

class NetflixTextStyles {
  static const TextStyle heroTitle = TextStyle(
    color: Colors.white,
    fontSize: 52,
    fontWeight: FontWeight.w900,
    height: 1.1,
  );

  static const TextStyle heroSubtitle = TextStyle(
    color: Colors.white,
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle heroBody = TextStyle(
    color: Colors.white,
    fontSize: 17,
  );

  static const TextStyle sectionTitle = TextStyle(
    color: Colors.white,
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle cardTitle = TextStyle(
    color: Colors.white,
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle cardBody = TextStyle(
    color: Colors.white70,
    fontSize: 15,
    height: 1.5,
  );

  static const TextStyle navLink = TextStyle(
    color: Colors.white,
    fontSize: 14,
  );

  static const TextStyle footerLink = TextStyle(
    color: Color(0xFF737373),
    fontSize: 13,
    decoration: TextDecoration.underline,
    decorationColor: Color(0xFF737373),
  );
}