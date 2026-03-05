import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default([]) List<CounterModel> counters,
    @Default([]) List<CounterModel> filteredCounters,
    @Default([]) List<String> availableGroups,
    @Default(null) String? selectedGroup,
    @Default(false) bool isLoading,
    @Default(0) int todayTotalIncrements,
    @Default(0) int todayActiveCounters,
    @Default(0) int currentStreak,
  }) = _HomeState;
}
