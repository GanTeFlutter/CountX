import 'package:flutter/material.dart';

@immutable
final class CounterColors {
  const CounterColors._();

  static const List<Color> palette = [
    Color(0xFF4CAF50), // Yeşil
    Color(0xFF2196F3), // Mavi
    Color(0xFFF44336), // Kırmızı
    Color(0xFFFF9800), // Turuncu
    Color(0xFF9C27B0), // Mor
    Color(0xFF009688), // Teal
    Color(0xFFE91E63), // Pembe
    Color(0xFF795548), // Kahverengi
    Color(0xFF607D8B), // BlueGrey
    Color(0xFFFFEB3B), // Sarı
  ];

  static Color fromIndex(int index) =>
      palette[index.clamp(0, palette.length - 1)];
}
