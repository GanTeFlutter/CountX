import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StatisticsHeader extends StatelessWidget {
  const StatisticsHeader({
    required this.totalAllTime,
    required this.currentStreak,
    required this.longestStreak,
    super.key,
  });

  final int totalAllTime;
  final int currentStreak;
  final int longestStreak;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppPaddings.l,
        vertical: AppPaddings.s,
      ),
      child: Padding(
        padding: AppPaddings.allL,
        child: Row(
          children: [
            _StatItem(
              value: '$totalAllTime',
              label: LocaleKeys.statistics_totalCount.tr(),
            ),
            _StatItem(
              value: '$currentStreak',
              label: LocaleKeys.statistics_currentStreak.tr(),
            ),
            _StatItem(
              value: '$longestStreak',
              label: LocaleKeys.statistics_longestStreak.tr(),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: AppPaddings.xs),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
