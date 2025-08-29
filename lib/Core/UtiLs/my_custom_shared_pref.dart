import 'package:shared_preferences/shared_preferences.dart';

class MyCustomSharedPreferences {
  static Future<void> myCustomSaveTokenMethod(String token) async {
    final SharedPreferences prefSet = await SharedPreferences.getInstance();
    prefSet.setString("token", token);
  }

  static Future<String?> myCustomGetTokenMethod() async {
    final SharedPreferences prefGet = await SharedPreferences.getInstance();
    return prefGet.getString("token");
  }
}
