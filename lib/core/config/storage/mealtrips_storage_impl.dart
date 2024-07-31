import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/core/config/storage/mealtrips_storage.dart';

/// app storage instance provider
final robinStorageProvider = Provider<MealTripsStorage>((ref) {
  final sharedPreferences = ref.read(secureStorageProvider);

  return MealTripsStorageImpl(sharedPreferences);
});

class MealTripsStorageImpl implements MealTripsStorage {
  MealTripsStorageImpl(this.prefs);

  final FlutterSecureStorage prefs;

  @override
  Future<void> clear() async {
    await prefs.deleteAll();
  }

  @override
  dynamic get(String key) async {
    return await prefs.read(key: key);
  }

  @override
  Future<void> remove(String key) async {
    await prefs.delete(key: key);
  }

  @override
  Future<void> set(String key, String? data) async {
    await prefs.write(key: key, value: data.toString());
  }

  @override
  Future<void> saveObject<T>(String key, T value) async {
    final valueString = _encode(value);
    await prefs.write(key: key, value: valueString);
  }

  @override
  Future<T?> getObject<T>(String key) async {
    final valueString = await prefs.read(key: key);
    if (valueString != null) {
      return _decode<T>(valueString);
    }
    return null;
  }

  String _encode<T>(T value) {
    if (T == String) {
      return value as String;
    } else if (T == int || T == double || T == bool) {
      return value.toString();
    } else {
      return json.encode(value);
    }
  }

  T _decode<T>(String valueString) {
    if (T == String) {
      return valueString as T;
    } else if (T == int) {
      return int.parse(valueString) as T;
    } else if (T == double) {
      return double.parse(valueString) as T;
    } else if (T == bool) {
      return valueString.toLowerCase() as T;
    } else {
      return json.decode(valueString) as T;
    }
  }
}
