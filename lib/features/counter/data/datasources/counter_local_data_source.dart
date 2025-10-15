import 'dart:convert';
import 'package:andrea/core/error/exceptions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:andrea/features/counter/data/models/counter_model.dart';

abstract class CounterLocalDataSource {
  Future<CounterModel> getLastCounter();
  Future<CounterModel> incrementCounter();
  Future<void> cacheCounter(CounterModel counterToCache);
}

const CACHED_COUNTER = 'CACHED_COUNTER';

class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  final SharedPreferences sharedPreferences;

  CounterLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<CounterModel> getLastCounter() {
    final jsonString = sharedPreferences.getString(CACHED_COUNTER);
    if (jsonString != null) {
      return Future.value(CounterModel.fromJson(json.decode(jsonString)));
    } else {
      throw CacheException();
    }
  }
  
  @override
  Future<CounterModel> incrementCounter() {
    final jsonString = sharedPreferences.getString(CACHED_COUNTER);
    if (jsonString != null) {
      final currentCounter = CounterModel.fromJson(json.decode(jsonString));
      final newCounter = CounterModel(value: currentCounter.value + 1);
      cacheCounter(newCounter);
      return Future.value(newCounter);
    } else {
      // If no counter is cached, start from 1
      final newCounter = CounterModel(value: 1);
      cacheCounter(newCounter);
      return Future.value(newCounter);
    }
  }

  @override
  Future<void> cacheCounter(CounterModel counterToCache) {
    return sharedPreferences.setString(
      CACHED_COUNTER,
      json.encode(counterToCache.toJson()),
    );
  }
}
