import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  final SharedPreferences sp;
  const SharedPreferencesService({required this.sp});

  Future<void> setBool(String key, bool value) async {
    await sp.setBool(key, value);
  }

  Future<bool> getBool(String key) async {
    return sp.getBool(key) ?? false;
  }
}
