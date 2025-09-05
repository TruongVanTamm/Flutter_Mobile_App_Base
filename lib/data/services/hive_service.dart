import 'package:hive/hive.dart';

abstract class StorageService<T> {
  Future<void> add(T data);
  Future<void> store(String key, T data);
  T? retrieve(String key);
  List<T> getAll();
  Future<void> delete(String key);
  Stream<BoxEvent> watch();
  Future<void> clear();
}

class HiveStorageService<T> implements StorageService<T> {
  late final Box<T> _box;

  HiveStorageService._(this._box);

  static HiveStorageService<T> create<T>(Box<T> box) {
    return HiveStorageService._(box);
  }

  @override
  Future<void> add(data) async {
    try {
      await _box.add(data);
    } catch (e) {
      throw Exception('Hive store failed: $e');
    }
  }

  @override
  Future<void> store(String key, T data) async {
    try {
      await _box.put(key, data);
    } catch (e) {
      throw Exception('Hive store failed: $e');
    }
  }

  @override
  T? retrieve(String key) {
    try {
      return _box.get(key);
    } catch (e) {
      throw Exception('Hive retrieve failed: \$e');
    }
  }

  @override
  List<T> getAll() {
    try {
      return _box.values.toList();
    } catch (e) {
      throw Exception('Hive retrieve failed: \$e');
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _box.delete(key);
    } catch (e) {
      throw Exception('Hive delete failed: \$e');
    }
  }

  @override
  Stream<BoxEvent> watch() {
    try {
      return _box.watch();
    } catch (e) {
      throw Exception('Hive watch failed: \$e');
    }
  }

  @override
  Future<void> clear() async {
    try {
      await _box.clear();
    } catch (e) {
      throw Exception('Hive clear failed: \$e');
    }
  }
}
