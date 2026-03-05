import 'package:akillisletme/feature/counter/state/counter_state.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_history_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/history_action.dart';
import 'package:akillisletme/product/cache/product_cache.dart';
import 'package:akillisletme/product/cache/shared_operation/shared_cache.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit({
    required CounterModel counter,
    required ProductCache productCache,
    required SharedCache sharedCache,
  })  : _productCache = productCache,
        _sharedCache = sharedCache,
        super(CounterState(counter: counter));

  final ProductCache _productCache;
  final SharedCache _sharedCache;

  void increment() {
    final current = state.counter;
    final previousValue = current.currentValue;
    final newValue = previousValue + current.stepSize;
    final updated = current.copyWith(
      currentValue: newValue,
      lastUpdatedAt: DateTime.now(),
    );
    _productCache.counterCache.update(updated);
    emit(state.copyWith(counter: updated));

    _recordHistory(
      counterId: current.id,
      action: HistoryAction.increment,
      value: current.stepSize,
      previousValue: previousValue,
      newValue: newValue,
    );

    _checkTarget(updated);
  }

  void decrement() {
    final current = state.counter;
    if (current.currentValue <= 0) return;
    final previousValue = current.currentValue;
    final newValue = (previousValue - 1).clamp(0, previousValue);
    final updated = current.copyWith(
      currentValue: newValue,
      lastUpdatedAt: DateTime.now(),
    );
    _productCache.counterCache.update(updated);
    emit(state.copyWith(counter: updated, targetReached: false));

    _recordHistory(
      counterId: current.id,
      action: HistoryAction.decrement,
      value: -1,
      previousValue: previousValue,
      newValue: newValue,
    );
  }

  void reset() {
    final current = state.counter;
    final previousValue = current.currentValue;
    final updated = current.copyWith(
      currentValue: 0,
      lastUpdatedAt: DateTime.now(),
    );
    _productCache.counterCache.update(updated);
    emit(state.copyWith(counter: updated, targetReached: false));

    _recordHistory(
      counterId: current.id,
      action: HistoryAction.reset,
      value: -previousValue,
      previousValue: previousValue,
      newValue: 0,
    );
  }

  void updateModel(CounterModel updated) {
    _productCache.counterCache.update(updated);
    emit(state.copyWith(counter: updated));
  }

  void _checkTarget(CounterModel counter) {
    final target = counter.targetValue;
    if (target != null && counter.currentValue >= target) {
      if (!state.targetReached) {
        if (_sharedCache.isVibrationEnabled) {
          HapticFeedback.heavyImpact();
        }

        // Sadece hedefi kaldır, sayaç değeri olduğu yerde kalır
        final cleared = counter.copyWith(
          targetValue: () => null,
          lastUpdatedAt: DateTime.now(),
        );
        _productCache.counterCache.update(cleared);
        emit(state.copyWith(counter: cleared, targetReached: true));
      }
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
