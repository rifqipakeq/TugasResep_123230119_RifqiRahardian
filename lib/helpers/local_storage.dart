import 'package:hive/hive.dart';

class LocalStorageHelper {
  static const String boxName = 'favoritesBox';

  static Future<void> init() async {
    await Hive.openBox(boxName);
  }

  static Box get _box => Hive.box(boxName);

  static Future<void> addFavorite(Map<String, dynamic> recipe) async {
    await _box.put(recipe['id'], recipe);
  }

  static Future<void> removeFavorite(String id) async {
    await _box.delete(id);
  }

  static bool isFavorite(String id) {
    return _box.containsKey(id);
  }

  static List<Map<String, dynamic>> getFavorites() {
    return _box.values.map((e) => Map<String, dynamic>.from(e)).toList();
  }
}
