import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class HeatMapLegend extends StatelessWidget {
  const HeatMapLegend({super.key});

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

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          LocaleKeys.statistics_less.tr(),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(width: AppPaddings.xs),
        for (final color in colors)
          Container(
            width: 14,
            height: 14,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        const SizedBox(width: AppPaddings.xs),
        Text(
          LocaleKeys.statistics_more.tr(),
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
