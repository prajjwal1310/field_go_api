import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceHelper {
  static SharedPreferences? sharedPreferences;

  static Future<void> initSharedPreferences() async{
    sharedPreferences = await SharedPreferences.getInstance();
  }
}