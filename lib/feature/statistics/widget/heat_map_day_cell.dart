import 'package:flutter/material.dart';

class HeatMapDayCell extends StatelessWidget {
  const HeatMapDayCell({
    required this.date,
    required this.count,
    required this.intensityLevel,
    this.size = 14.0,
    super.key,
  });

  final DateTime date;
  final int count;
  final int intensityLevel;
  final double size;

  static int levelFromCount(int count) {
    if (count == 0) return 0;
    if (count <= 5) return 1;
    if (count <= 15) return 2;
    if (count <= 30) return 3;
    return 4;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final colors = [
      cs.surfaceContainerHighest.withValues(alpha: 0.3),
      cs.primary.withValues(alpha: 0.2),
      cs.primary.withValues(alpha: 0.4),
      cs.primary.withValues(alpha: 0.7),
      cs.primary,
    ];

    return Tooltip(
      message: '$count',
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: colors[intensityLevel.clamp(0, 4)],
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );
  }
}
