import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'counter_state.freezed.dart';

@freezed
abstract class CounterState with _$CounterState {
  const factory CounterState({
    required CounterModel counter,
    @Default(false) bool targetReached,
  }) = _CounterState;
}
