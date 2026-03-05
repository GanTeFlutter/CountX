import 'package:flutter/material.dart';

class CountDisplay extends StatelessWidget {
  const CountDisplay({
    required this.value,
    required this.color,
    super.key,
  });

  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Subtle glow behind number
        Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                color.withValues(alpha: 0.1),
                Colors.transparent,
              ],
            ),
          ),
        ),
        // Animated number
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) {
            final slideIn = Tween<Offset>(
              begin: const Offset(0, -0.3),
              end: Offset.zero,
            ).animate(animation);
            return SlideTransition(
              position: slideIn,
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: Text(
            '$value',
            key: ValueKey(value),
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 88,
                  fontWeight: FontWeight.w800,
                  color: color,
                  letterSpacing: -2,
                ),
          ),
        ),
      ],
    );
  }
}
