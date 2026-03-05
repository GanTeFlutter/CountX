import 'package:akillisletme/product/cache/cache_manager.dart';
import 'package:akillisletme/product/cache/hive_v2/hive_operation_manager.dart';
import 'package:akillisletme/product/cache/hive_v2/model/app_cache_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_history_model.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';

final class ProductCache {
  ProductCache({required CacheManager cacheManager})
      : _cacheManager = cacheManager;

  final CacheManager _cacheManager;

  final HiveOperationManager<AppCacheModel> _appModelCache =
      HiveOperationManager<AppCacheModel>();

  final HiveOperationManager<CounterModel> _counterCache =
      HiveOperationManager<CounterModel>();

  final HiveOperationManager<CounterHistoryModel> _historyCache =
      HiveOperationManager<CounterHistoryModel>();

  CacheOperation<AppCacheModel> get appModelCache => _appModelCache;
  CacheOperation<CounterModel> get counterCache => _counterCache;
  CacheOperation<CounterHistoryModel> get historyCache => _historyCache;

  Future<void> init() async {
    await _cacheManager.init([
      const AppCacheModel(),
      CounterModel.empty(),
      CounterHistoryModel.empty(),
    ]);
    // Box'ları burada açıyoruz — setupLocator()'da await edildiği için
    // HomeCubit.loadCounters() çağrıldığında box'lar hazır olur.
    await _appModelCache.ensureInitialized();
    await _counterCache.ensureInitialized();
    await _historyCache.ensureInitialized();
  }
}
