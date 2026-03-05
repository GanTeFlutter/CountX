import 'package:akillisletme/product/cache/cache_manager.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'counter_model.g.dart';

@JsonSerializable()
final class CounterModel with CacheModel, EquatableMixin {
  const CounterModel({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.lastUpdatedAt,
    this.currentValue = 0,
    this.targetValue,
    this.stepSize = 1,
    this.colorIndex = 0,
    this.groupName,
    this.sortOrder = 0,
  });

  factory CounterModel.fromJson(Map<String, dynamic> json) {
    return _$CounterModelFromJson(json);
  }

  factory CounterModel.empty() {
    final now = DateTime.now();
    return CounterModel(
      id: '',
      name: '',
      createdAt: now,
      lastUpdatedAt: now,
    );
  }

  @override
  final String id;
  final String name;
  final int currentValue;
  final int? targetValue;
  final int stepSize;
  final int colorIndex;
  final String? groupName;
  final DateTime createdAt;
  final DateTime lastUpdatedAt;
  final int sortOrder;

  @override
  List<Object?> get props => [
        id,
        name,
        currentValue,
        targetValue,
        stepSize,
        colorIndex,
        groupName,
        createdAt,
        lastUpdatedAt,
        sortOrder,
      ];

  CounterModel copyWith({
    String? id,
    String? name,
    int? currentValue,
    int? Function()? targetValue,
    int? stepSize,
    int? colorIndex,
    String? Function()? groupName,
    DateTime? createdAt,
    DateTime? lastUpdatedAt,
    int? sortOrder,
  }) {
    return CounterModel(
      id: id ?? this.id,
      name: name ?? this.name,
      currentValue: currentValue ?? this.currentValue,
      targetValue: targetValue != null ? targetValue() : this.targetValue,
      stepSize: stepSize ?? this.stepSize,
      colorIndex: colorIndex ?? this.colorIndex,
      groupName: groupName != null ? groupName() : this.groupName,
      createdAt: createdAt ?? this.createdAt,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  CounterModel fromDynamicJson(dynamic json) {
    if (json is! Map<String, dynamic>) throw Exception('Invalid json type');
    return CounterModel.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$CounterModelToJson(this);
}
