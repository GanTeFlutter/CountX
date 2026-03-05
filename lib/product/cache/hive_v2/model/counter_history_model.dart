import 'package:akillisletme/product/cache/cache_manager.dart';
import 'package:akillisletme/product/cache/hive_v2/model/history_action.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'counter_history_model.g.dart';

@JsonSerializable()
final class CounterHistoryModel with CacheModel, EquatableMixin {
  const CounterHistoryModel({
    required this.id,
    required this.counterId,
    required this.action,
    required this.value,
    required this.previousValue,
    required this.newValue,
    required this.timestamp,
  });

  factory CounterHistoryModel.fromJson(Map<String, dynamic> json) {
    return _$CounterHistoryModelFromJson(json);
  }

  factory CounterHistoryModel.empty() {
    return CounterHistoryModel(
      id: '',
      counterId: '',
      action: HistoryAction.increment,
      value: 0,
      previousValue: 0,
      newValue: 0,
      timestamp: DateTime.now(),
    );
  }

  @override
  final String id;
  final String counterId;
  final HistoryAction action;
  final int value;
  final int previousValue;
  final int newValue;
  final DateTime timestamp;

  @override
  List<Object?> get props => [
        id,
        counterId,
        action,
        value,
        previousValue,
        newValue,
        timestamp,
      ];

  CounterHistoryModel copyWith({
    String? id,
    String? counterId,
    HistoryAction? action,
    int? value,
    int? previousValue,
    int? newValue,
    DateTime? timestamp,
  }) {
    return CounterHistoryModel(
      id: id ?? this.id,
      counterId: counterId ?? this.counterId,
      action: action ?? this.action,
      value: value ?? this.value,
      previousValue: previousValue ?? this.previousValue,
      newValue: newValue ?? this.newValue,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  CounterHistoryModel fromDynamicJson(dynamic json) {
    if (json is! Map<String, dynamic>) throw Exception('Invalid json type');
    return CounterHistoryModel.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$CounterHistoryModelToJson(this);
}
