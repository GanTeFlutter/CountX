import 'package:akillisletme/feature/home/state/home_state.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_history_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/history_action.dart';
import 'package:akillisletme/product/cache/product_cache.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required ProductCache productCache})
      : _productCache = productCache,
        super(const HomeState());

  final ProductCache _productCache;

  void loadCounters() {
    emit(state.copyWith(isLoading: true));
    _pruneOldHistory();
    final counters = _productCache.counterCache.getAll()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    emit(state.copyWith(counters: counters, isLoading: false));
    _recomputeFilters();
    loadDailySummary();
  }

  void addCounter(CounterModel counter) {
    _productCache.counterCache.add(counter);
    final counters = List.of(state.counters)..add(counter);
    emit(state.copyWith(counters: counters));
    _recomputeFilters();
  }

  void updateCounter(CounterModel counter) {
    final updated = counter.copyWith(lastUpdatedAt: DateTime.now());
    _productCache.counterCache.update(updated);
    final counters = state.counters.map((c) {
      return c.id == updated.id ? updated : c;
    }).toList();
    emit(state.copyWith(counters: counters));
    _recomputeFilters();
  }

  void deleteCounter(String id) {
    final counter = _productCache.counterCache.get(id);
    if (counter != null) {
      _productCache.counterCache.delete(counter);
      final counters = state.counters.where((c) => c.id != id).toList();
      emit(state.copyWith(counters: counters));
      _recomputeFilters();
    }
  }

  void incrementCounter(CounterModel counter) {
    final previousValue = counter.currentValue;
    final newValue = previousValue + counter.stepSize;
    final updated = counter.copyWith(
      currentValue: newValue,
      lastUpdatedAt: DateTime.now(),
    );
    _productCache.counterCache.update(updated);
    _recordHistory(
      counterId: counter.id,
      action: HistoryAction.increment,
      value: counter.stepSize,
      previousValue: previousValue,
      newValue: newValue,
    );
    final counters = state.counters.map((c) {
      return c.id == updated.id ? updated : c;
    }).toList();
    emit(state.copyWith(
      counters: counters,
      todayTotalIncrements: state.todayTotalIncrements + 1,
    ));
    _recomputeFilters();
  }

  void decrementCounter(CounterModel counter) {
    if (counter.currentValue <= 0) return;
    final previousValue = counter.currentValue;
    final newValue = previousValue - 1;
    final updated = counter.copyWith(
      currentValue: newValue,
      lastUpdatedAt: DateTime.now(),
    );
    _productCache.counterCache.update(updated);
    _recordHistory(
      counterId: counter.id,
      action: HistoryAction.decrement,
      value: -1,
      previousValue: previousValue,
      newValue: newValue,
    );
    final counters = state.counters.map((c) {
      return c.id == updated.id ? updated : c;
    }).toList();
    emit(state.copyWith(
      counters: counters,
      todayTotalIncrements:
          (state.todayTotalIncrements - 1).clamp(0, state.todayTotalIncrements),
    ));
    _recomputeFilters();
  }

  void reorderCounters(int oldIndex, int newIndex) {
    final filtered = List.of(state.filteredCounters);
    final item = filtered.removeAt(oldIndex);
    final adjustedIndex = newIndex > oldIndex ? newIndex - 1 : newIndex;
    filtered.insert(adjustedIndex, item);

    for (var i = 0; i < filtered.length; i++) {
      _productCache.counterCache.update(
        filtered[i].copyWith(sortOrder: i),
      );
    }

    // Rebuild full counters list with updated sort orders
    final updatedIds = {for (var i = 0; i < filtered.length; i++) filtered[i].id: i};
    final counters = state.counters.map((c) {
      final newOrder = updatedIds[c.id];
      return newOrder != null ? c.copyWith(sortOrder: newOrder) : c;
    }).toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    emit(state.copyWith(counters: counters));
    _recomputeFilters();
  }

  void filterByGroup(String? group) {
    emit(state.copyWith(selectedGroup: group));
    _recomputeFilters();
  }

  void loadDailySummary() {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);

    final todayIncrements = _productCache.historyCache.getWhere(
      (h) =>
          h.timestamp.isAfter(todayStart) &&
          h.action == HistoryAction.increment,
    );

    final todayTotal = todayIncrements.length;
    final todayActiveCounterIds =
        todayIncrements.map((h) => h.counterId).toSet();

    // Limit streak calculation to last 365 days
    final cutoff = now.subtract(const Duration(days: 365));
    final recentHistory = _productCache.historyCache.getWhere(
      (h) =>
          h.timestamp.isAfter(cutoff) &&
          h.action == HistoryAction.increment,
    );
    final streak = _calculateStreak(recentHistory);

    emit(state.copyWith(
      todayTotalIncrements: todayTotal,
      todayActiveCounters: todayActiveCounterIds.length,
      currentStreak: streak,
    ));
  }

  int _calculateStreak(List<CounterHistoryModel> history) {
    if (history.isEmpty) return 0;

    final activeDays = <DateTime>{};
    for (final entry in history) {
      final d = entry.timestamp;
      activeDays.add(DateTime(d.year, d.month, d.day));
    }

    final sortedDays = activeDays.toList()..sort((a, b) => b.compareTo(a));

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final yesterday = todayDate.subtract(const Duration(days: 1));

    if (sortedDays.first != todayDate && sortedDays.first != yesterday) {
      return 0;
    }

    var streak = 1;
    for (var i = 0; i < sortedDays.length - 1; i++) {
      final diff = sortedDays[i].difference(sortedDays[i + 1]).inDays;
      if (diff == 1) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  void _recomputeFilters() {
    final group = state.selectedGroup;
    final filtered = group == null
        ? List.of(state.counters)
        : state.counters.where((c) => c.groupName == group).toList();
    final groups = state.counters
        .map((c) => c.groupName)
        .whereType<String>()
        .toSet()
        .toList()
      ..sort();
    emit(state.copyWith(filteredCounters: filtered, availableGroups: groups));
  }

  void _pruneOldHistory() {
    final cutoff = DateTime.now().subtract(const Duration(days: 90));
    final old = _productCache.historyCache.getWhere(
      (h) => h.timestamp.isBefore(cutoff),
    );
    for (final entry in old) {
      _productCache.historyCache.delete(entry);
    }
  }

  void _recordHistory({
    required String counterId,
    required HistoryAction action,
    required int value,
    required int previousValue,
    required int newValue,
  }) {
    final entry = CounterHistoryModel(
      id: const Uuid().v4(),
      counterId: counterId,
      action: action,
      value: value,
      previousValue: previousValue,
      newValue: newValue,
      timestamp: DateTime.now(),
    );
    _productCache.historyCache.add(entry);
  }
}
