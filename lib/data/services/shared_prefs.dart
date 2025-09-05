import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  static late final SharedPreferences instance;

  SharedPrefs._();

  static Future<void> init() async {
    instance = await SharedPreferences.getInstance();
  }
}

Future<bool?> setPrefString(String key, String value) {
  return SharedPrefs.instance.setString(key, value);
}

Future<bool?> setPrefInt(String key, int value) {
  return SharedPrefs.instance.setInt(key, value);
}

Future<bool?> setPrefBool(String key, bool value) {
  return SharedPrefs.instance.setBool(key, value);
}

bool? getPrefBool({required String key}) {
  try {
    return SharedPrefs.instance.getBool(key);
  } catch (e) {
    return null;
  }
}

String? getPrefString({required String key}) {
  try {
    return SharedPrefs.instance.getString(key);
  } catch (e) {
    return null;
  }
}

int? getPrefInt({required String key}) {
  try {
    return SharedPrefs.instance.getInt(key);
  } catch (e) {
    return null;
  }
}
