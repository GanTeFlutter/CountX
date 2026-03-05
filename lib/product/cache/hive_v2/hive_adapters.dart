// ignore_for_file: unused_element, document_ignores

import 'package:akillisletme/product/cache/hive_v2/model/app_cache_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_history_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/history_action.dart';
import 'package:hive_ce/hive.dart';

@GenerateAdapters([
  AdapterSpec<AppCacheModel>(),
  AdapterSpec<CounterModel>(),
  AdapterSpec<CounterHistoryModel>(),
  AdapterSpec<HistoryAction>(),
])
part 'hive_adapters.g.dart';
