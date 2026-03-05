import 'dart:math' as math;

import 'package:akillisletme/feature/home/widget/add_counter_sheet.dart';
import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: AppPaddings.allXxl,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: CustomPaint(
                painter: _DashedCirclePainter(
                  color: cs.primary.withValues(alpha: 0.3),
                ),
                child: Center(
                  child: Icon(
                    Icons.touch_app_rounded,
                    size: 48,
                    color: cs.primary.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppPaddings.l),
            Text(
              LocaleKeys.home_emptyTitle.tr(),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: cs.onSurface.withValues(alpha: 0.6),
                  ),
            ),
            const SizedBox(height: AppPaddings.s),
            Text(
              LocaleKeys.home_emptySubtitle.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: cs.onSurface.withValues(alpha: 0.4),
                  ),
            ),
            const SizedBox(height: AppPaddings.xl),
            TextButton.icon(
              onPressed: () => AddCounterSheet.show(context),
              icon: const Icon(Icons.add),
              label: Text(LocaleKeys.home_addCounter.tr()),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  _DashedCirclePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final radius = size.width / 2;
    final center = Offset(radius, radius);
    const dashCount = 24;
    const dashArc = (2 * math.pi) / dashCount;
    const gapFraction = 0.4;

    for (var i = 0; i < dashCount; i++) {
      final startAngle = i * dashArc;
      const sweepAngle = dashArc * (1 - gapFraction);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - 1),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashedCirclePainter oldDelegate) =>
      color != oldDelegate.color;
}
