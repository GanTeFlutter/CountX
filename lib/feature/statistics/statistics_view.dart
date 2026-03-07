import 'package:akillisletme/feature/statistics/state/statistics_cubit.dart';
import 'package:akillisletme/feature/statistics/state/statistics_state.dart';
import 'package:akillisletme/feature/statistics/widget/heat_map_calendar.dart';
import 'package:akillisletme/feature/statistics/widget/statistics_header.dart';
import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:akillisletme/product/service/service_locator.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatisticsView extends StatelessWidget {
  const StatisticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StatisticsCubit(
        productCache: locator.productCache,
      )..loadStatistics(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(LocaleKeys.statistics_title.tr()),
        ),
        body: SafeArea(
          top: false,
          bottom: false,
          child: BlocBuilder<StatisticsCubit, StatisticsState>(
            builder: (context, state) {
              return Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPaddings.l,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: AppPaddings.s),
                        BlocSelector<StatisticsCubit, StatisticsState,
                            (Map<String, String>, String?)>(
                          selector: (state) => (
                            state.counterNames,
                            state.selectedCounterId,
                          ),
                          builder: (context, data) {
                            final counterNames = data.$1;
                            final selectedCounterId = data.$2;
                            if (counterNames.isEmpty) {
                              return const SizedBox.shrink();
                            }
                            return _CounterFilterChips(
                              counterNames: counterNames,
                              selectedCounterId: selectedCounterId,
                            );
                          },
                        ),
                        const SizedBox(height: AppPaddings.s),
                        StatisticsHeader(
                          totalAllTime: state.totalAllTime,
                          currentStreak: state.currentStreak,
                          longestStreak: state.longestStreak,
                        ),
                        const SizedBox(height: AppPaddings.l),
                        Text(
                          LocaleKeys.statistics_activityTitle.tr(),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppPaddings.s),
                        HeatMapCalendar(dailyCounts: state.dailyCounts),
                        const SizedBox(height: AppPaddings.xxl),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _CounterFilterChips extends StatelessWidget {
  const _CounterFilterChips({
    required this.counterNames,
    required this.selectedCounterId,
  });
  final Map<String, String> counterNames;
  final String? selectedCounterId;

  @override
  Widget build(BuildContext context) {
    if (counterNames.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ChoiceChip(
            label: Text(LocaleKeys.home_allGroups.tr()),
            selected: selectedCounterId == null,
            onSelected: (_) =>
                context.read<StatisticsCubit>().filterByCounter(null),
          ),
          const SizedBox(width: AppPaddings.s),
          for (final entry in counterNames.entries) ...[
            ChoiceChip(
              label: Text(entry.value),
              selected: selectedCounterId == entry.key,
              onSelected: (_) =>
                  context.read<StatisticsCubit>().filterByCounter(entry.key),
            ),
            const SizedBox(width: AppPaddings.s),
          ],
        ],
      ),
    );
  }
}
