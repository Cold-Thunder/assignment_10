import 'package:shared_preferences/shared_preferences.dart';

import '../constants/shared_pref_keys.dart';

class LocalStorageService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setTheme({required bool darkMode}) async {
    await _prefs.setBool(SharedPrefKeys.themeMode, darkMode);
  }

  static bool getTheme() {
    return _prefs.getBool(SharedPrefKeys.themeMode) ?? false;
  }

  static Future<void> setRememberLog({required bool remember})async{
    await _prefs.setBool(SharedPrefKeys.rememberKey, remember);
  }

  static bool getRememberLog(){
    return _prefs.getBool(SharedPrefKeys.rememberKey) ?? false;
  }

  static void clearStorage(){
    _prefs.clear();
  }

  
  static Future<void> setAccountId({required String accountId})async{
    await _prefs.setString(SharedPrefKeys.accountId, accountId);
  }

  static String getAccountId(){
    return _prefs.getString(SharedPrefKeys.accountId) ?? '';
  }

  static Future<void> clearLocationData() async {
    await _prefs.remove(SharedPrefKeys.userLocation);
  }

  static Future<void> setAlreadyShownTut() async {
    await _prefs.setBool(SharedPrefKeys.alreadyShown, true);
  }

  static  bool? getAlreadyShownTut(){
    return _prefs.getBool(SharedPrefKeys.alreadyShown);
  }

  static Future<void> setQuickActionShownTut() async {
    await _prefs.setBool(SharedPrefKeys.quickActionsTutShown, true);
  }

  static  bool? getQuickActionShownTut(){
    return _prefs.getBool(SharedPrefKeys.quickActionsTutShown);
  }

  static Future<void> setFirstEmailReg({required String email}) async {
    await _prefs.setString(SharedPrefKeys.firstRegEmail, email);
  }

  static  String? getFirstEmailReg(){
    return _prefs.getString(SharedPrefKeys.firstRegEmail);
  }
}