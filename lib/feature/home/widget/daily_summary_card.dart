import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:akillisletme/product/navigation/app_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DailySummaryCard extends StatelessWidget {
  const DailySummaryCard({
    required this.todayTotalIncrements,
    required this.todayActiveCounters,
    required this.currentStreak,
    super.key,
  });

  final int todayTotalIncrements;
  final int todayActiveCounters;
  final int currentStreak;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPaddings.l,
        vertical: AppPaddings.s,
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              cs.primaryContainer,
              cs.surface,
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cs.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => const StatisticsRoute().push<void>(context),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: AppPaddings.allL,
              child: Row(
                children: [
                  _SummaryItem(
                    icon: Icons.touch_app_rounded,
                    value: '$todayTotalIncrements',
                    label: LocaleKeys.statistics_todayCount.tr(),
                  ),
                  _VerticalDivider(color: cs.onSurface),
                  _SummaryItem(
                    icon: Icons.grid_view_rounded,
                    value: '$todayActiveCounters',
                    label: LocaleKeys.statistics_activeCounters.tr(),
                  ),
                  _VerticalDivider(color: cs.onSurface),
                  _SummaryItem(
                    icon: Icons.local_fire_department_rounded,
                    value: '$currentStreak',
                    label: LocaleKeys.statistics_streakDays.tr(),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: cs.onSurface.withValues(alpha: 0.3),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 32,
      color: color.withValues(alpha: 0.12),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: cs.primaryContainer,
            child: Icon(icon, color: cs.primary, size: 16),
          ),
          const SizedBox(height: AppPaddings.xs),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: cs.onSurface.withValues(alpha: 0.6),
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
