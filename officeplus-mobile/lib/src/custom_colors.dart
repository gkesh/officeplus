import 'package:flutter/material.dart';

class CustomColors {
  static final Color text = _parseHexCode("#333333");
  static final Color error = _parseHexCode("#ED553B");
  static final Color muted = _parseHexCode("#B4B4B4");
  static final Color success = _parseHexCode("#3CAEA3");
  static final Color primary = _parseHexCode("#F85F6A");
  static final Color accent = _parseHexCode("#F6D55C");
  static const Color background = Color(0xFFFFFFFF);

  static Color _parseHexCode(String hex) {
    final hexCode = hex.replaceAll("#", "");
    return Color(int.parse('FF$hexCode', radix: 16));
  }
}