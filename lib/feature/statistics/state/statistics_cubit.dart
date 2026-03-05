import 'package:akillisletme/feature/statistics/state/statistics_state.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_history_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/history_action.dart';
import 'package:akillisletme/product/cache/product_cache.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  StatisticsCubit({required ProductCache productCache})
      : _productCache = productCache,
        super(const StatisticsState());

  final ProductCache _productCache;
  List<CounterHistoryModel>? _cachedHistory;

  void loadStatistics({String? counterId}) {
    emit(state.copyWith(selectedCounterId: counterId));

    _cachedHistory ??= _productCache.historyCache.getAll();
    final allHistory = _cachedHistory!;

    final counterNames = <String, String>{};
    for (final c in _productCache.counterCache.getAll()) {
      counterNames[c.id] = c.name;
    }

    final filtered = counterId != null
        ? allHistory.where((h) => h.counterId == counterId).toList()
        : allHistory;

    final increments =
        filtered.where((h) => h.action == HistoryAction.increment).toList();

    final dailyCounts = <DateTime, int>{};
    for (final entry in increments) {
      final d = entry.timestamp;
      final dateKey = DateTime(d.year, d.month, d.day);
      dailyCounts[dateKey] = (dailyCounts[dateKey] ?? 0) + 1;
    }

    final sortedDays = dailyCounts.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    final currentStreak = _calculateCurrentStreak(sortedDays);
    final longestStreak = _calculateLongestStreak(sortedDays);

    emit(state.copyWith(
      dailyCounts: dailyCounts,
      totalAllTime: increments.length,
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      counterNames: counterNames,
    ));
  }

  int _calculateCurrentStreak(List<DateTime> sortedDaysDesc) {
    if (sortedDaysDesc.isEmpty) return 0;
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final yesterday = todayDate.subtract(const Duration(days: 1));

    if (sortedDaysDesc.first != todayDate &&
        sortedDaysDesc.first != yesterday) {
      return 0;
    }

    var streak = 1;
    for (var i = 0; i < sortedDaysDesc.length - 1; i++) {
      final diff = sortedDaysDesc[i].difference(sortedDaysDesc[i + 1]).inDays;
      if (diff == 1) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  int _calculateLongestStreak(List<DateTime> sortedDaysDesc) {
    if (sortedDaysDesc.isEmpty) return 0;
    final sortedAsc = sortedDaysDesc.reversed.toList();

    var longest = 1;
    var current = 1;
    for (var i = 1; i < sortedAsc.length; i++) {
      final diff = sortedAsc[i].difference(sortedAsc[i - 1]).inDays;
      if (diff == 1) {
        current++;
        if (current > longest) longest = current;
      } else {
        current = 1;
      }
    }
    return longest;
  }

  void filterByCounter(String? counterId) {
    loadStatistics(counterId: counterId);
  }
}
