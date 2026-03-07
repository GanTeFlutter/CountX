import 'package:akillisletme/feature/home/state/home_cubit.dart';
import 'package:akillisletme/feature/home/state/home_state.dart';
import 'package:akillisletme/feature/home/widget/add_counter_sheet.dart';
import 'package:akillisletme/feature/home/widget/counter_card.dart';
import 'package:akillisletme/feature/home/widget/daily_summary_card.dart';
import 'package:akillisletme/feature/home/widget/empty_state.dart';
import 'package:akillisletme/feature/home/widget/group_filter_bar.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:akillisletme/product/navigation/app_router.dart';
import 'package:akillisletme/product/utils/app_messenger.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocaleKeys.home_title.tr(),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart_rounded),
            onPressed: () => const StatisticsRoute().push<void>(context),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => const SettingsRoute().push<void>(context),
          ),
        ],
      ),
      body: Column(
        children: [
          BlocSelector<HomeCubit, HomeState, (int, int, int)>(
            selector: (state) => (
              state.todayTotalIncrements,
              state.todayActiveCounters,
              state.currentStreak,
            ),
            builder: (context, summary) {
              return DailySummaryCard(
                todayTotalIncrements: summary.$1,
                todayActiveCounters: summary.$2,
                currentStreak: summary.$3,
              );
            },
          ),
          BlocSelector<HomeCubit, HomeState, (List<String>, String?)>(
            selector: (state) => (
              state.availableGroups,
              state.selectedGroup,
            ),
            builder: (context, data) {
              final groups = data.$1;
              final selectedGroup = data.$2;
              if (groups.isEmpty) return const SizedBox.shrink();
              return GroupFilterBar(
                groups: groups,
                selectedGroup: selectedGroup,
                onGroupSelected: context.read<HomeCubit>().filterByGroup,
              );
            },
          ),
          Expanded(
            child: BlocSelector<HomeCubit, HomeState, List<CounterModel>>(
              selector: (state) => state.filteredCounters,
              builder: (context, filtered) {
                if (filtered.isEmpty) return const EmptyState();
                final cubit = context.read<HomeCubit>();
                return ReorderableListView.builder(
                  padding: const EdgeInsets.only(
                    left: AppPaddings.l,
                    right: AppPaddings.l,
                    top: AppPaddings.s,
                    bottom: 120,
                  ),
                  itemCount: filtered.length,
                  onReorder: cubit.reorderCounters,
                  itemBuilder: (context, index) {
                    final counter = filtered[index];
                    return CounterCard(
                      key: ValueKey(counter.id),
                      counter: counter,
                      onTap: () => CounterRoute(
                        $extra: counter.id,
                      ).push<void>(context),
                      onIncrement: () => cubit.incrementCounter(counter),
                      onDecrement: () => cubit.decrementCounter(counter),
                      onDelete: () =>
                          _confirmDelete(context, cubit, counter.id),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => AddCounterSheet.show(context),
        icon: const Icon(Icons.add),
        label: Text(LocaleKeys.home_addCounter.tr()),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    HomeCubit cubit,
    String counterId,
  ) async {
    final confirmed = await context.showConfirmDialog(
      title: LocaleKeys.home_deleteConfirmTitle.tr(),
      message: LocaleKeys.home_deleteConfirmMessage.tr(),
      isDestructive: true,
    );
    if (confirmed) {
      cubit.deleteCounter(counterId);
    }
  }
}
