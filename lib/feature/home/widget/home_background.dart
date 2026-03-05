import 'dart:math';

import 'package:akillisletme/product/service/service_locator.dart';
import 'package:flutter/material.dart';

/// Arka plan animasyonu — yüzen "+1".."+9" sayıları.
class HomeBackground extends StatefulWidget {
  const HomeBackground({super.key});

  static final enabledNotifier = ValueNotifier<bool>(
    locator.sharedCache.isBackgroundAnimationEnabled,
  );

  @override
  State<HomeBackground> createState() => _HomeBackgroundState();
}

class _HomeBackgroundState extends State<HomeBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_FloatingText> _items;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 40),
      vsync: this,
    );

    if (HomeBackground.enabledNotifier.value) _controller.repeat(reverse: true);
    HomeBackground.enabledNotifier.addListener(_onToggle);

    final rng = Random(42);
    _items = List.generate(12, (i) {
      return _FloatingText(
        text: '+${rng.nextInt(9) + 1}',
        x: rng.nextDouble() * 1.4 - 0.2,
        y: rng.nextDouble(),
        speed: 0.15 + rng.nextDouble() * 0.35,
        opacity: 0.04 + rng.nextDouble() * 0.05,
        fontSize: 14.0 + rng.nextDouble() * 10,
        angle: 0,
      );
    });
  }

  void _onToggle() {
    if (HomeBackground.enabledNotifier.value) {
      _controller.repeat(reverse: true);
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    HomeBackground.enabledNotifier.removeListener(_onToggle);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final cs = Theme.of(context).colorScheme;
    return ValueListenableBuilder<bool>(
      valueListenable: HomeBackground.enabledNotifier,
      builder: (context, enabled, _) {
        if (!enabled) return const SizedBox.shrink();
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              size: size,
              painter: _TextBackgroundPainter(
                progress: _controller.value,
                items: _items,
                color: cs.primary,
              ),
            );
          },
        );
      },
    );
  }
}

class _FloatingText {
  const _FloatingText({
    required this.text,
    required this.x,
    required this.y,
    required this.speed,
    required this.opacity,
    required this.fontSize,
    required this.angle,
  });
  final String text;
  final double x;
  final double y;
  final double speed;
  final double opacity;
  final double fontSize;
  final double angle;
}

class _TextBackgroundPainter extends CustomPainter {
  _TextBackgroundPainter({
    required this.progress,
    required this.items,
    required this.color,
  }) {
    // Pre-create and layout TextPainters in constructor
    _painters = items.map((item) {
      final textStyle = TextStyle(
        color: color.withValues(alpha: item.opacity),
        fontSize: item.fontSize,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.5,
      );
      return TextPainter(
        text: TextSpan(text: item.text, style: textStyle),
        textDirection: TextDirection.ltr,
      )..layout();
    }).toList();
  }

  final double progress;
  final List<_FloatingText> items;
  final Color color;
  late final List<TextPainter> _painters;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      final tp = _painters[i];
      final yOffset = (item.y + progress * item.speed) % 1.3 - 0.15;
      final cx = item.x * size.width;
      final cy = yOffset * size.height;

      canvas
        ..save()
        ..translate(cx, cy)
        ..rotate(item.angle);

      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_TextBackgroundPainter oldDelegate) =>
      progress != oldDelegate.progress;
}
