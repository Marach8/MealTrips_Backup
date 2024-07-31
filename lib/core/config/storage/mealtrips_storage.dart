import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

abstract class MealTripsStorage {
  /// removes a stored value from the storage
  Future<void> remove(String key);

  /// retrives a store value from the storage
  dynamic get(String key);

  /// stores a vlaue in the storage
  Future<void> set(String key, String? data);

  /// clears the storage
  Future<void> clear();


  Future<void> saveObject<T>(String key, T value);

  Future<T?> getObject<T>(String key);

}