import 'package:flutter/material.dart';

extension HexColor on Color {
  static Color hexString(String color) {
    color = color.replaceAll('#', '');
    if (color.length == 6) {
      color = 'FF$color';
    }
    return Color(int.parse(color, radix: 16));
  }
}

class AppColors {
  static Color black = HexColor.hexString('#000000');
  static Color white = HexColor.hexString('#FFFFFF');
  static Color greenFill = HexColor.hexString('#DFF3E8');
  static Color primary = HexColor.hexString('#176B50');
  static Color background = HexColor.hexString('#E4EBE7');
  static Color grey = HexColor.hexString('#89938D');
  static Color stroke = HexColor.hexString('#E4EBE7');
  static Color yellowStroke = HexColor.hexString('#F59E0B');
  static Color yellowFill = HexColor.hexString('#FFFBEB');
  static Color lightGreen = HexColor.hexString('#22C55E');
  static Color grey1 = HexColor.hexString('#EEF4F1');
  static Color background1 = HexColor.hexString('#EEF4F1');
  static Color green2 = HexColor.hexString('#34D399');
  static Color blue = HexColor.hexString('#60A5FA');
  static Color purple = HexColor.hexString('#A78BFA');
  static Color pink = HexColor.hexString('#FB7185');
  static Color orange = HexColor.hexString('#F97316');
  static Color green3 = HexColor.hexString('#14B8A6');
  static Color red = HexColor.hexString('#EF4444');
  static List<Color> colors = [
    primary,
    green2,
    yellowStroke,
    blue,
    purple,
    pink,
    orange,
    green3
  ]; 
}
