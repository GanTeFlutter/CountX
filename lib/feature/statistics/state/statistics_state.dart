import 'package:freezed_annotation/freezed_annotation.dart';

part 'statistics_state.freezed.dart';

@freezed
abstract class StatisticsState with _$StatisticsState {
  const factory StatisticsState({
    @Default({}) Map<DateTime, int> dailyCounts,
    @Default(0) int totalAllTime,
    @Default(0) int currentStreak,
    @Default(0) int longestStreak,
    @Default(null) String? selectedCounterId,
    @Default({}) Map<String, String> counterNames,
  }) = _StatisticsState;
}
