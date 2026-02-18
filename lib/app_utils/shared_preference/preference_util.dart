import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vinder_carlising_app/app_utils/shared_preference/preference_key_values.dart';

class PreferenceUtils {

  // set data
  setDealerId({required String dealerId}) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString(PreferencesValue.dealerId, dealerId);
  }
  setUserId({required String userId}) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString(PreferencesValue.userId, userId);
  }
  // get data
  getDealerId() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    debugPrint("dealerId--- ${sharedPreferences.getString(PreferencesValue.dealerId)}");
    return sharedPreferences.getString(PreferencesValue.dealerId);
  }
  getUserId() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    debugPrint("userId--- ${sharedPreferences.getString(PreferencesValue.userId)}");
    return sharedPreferences.getString(PreferencesValue.userId);
  }

  clearPreference() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString(PreferencesValue.dealerId,"");
    sharedPreferences.setString(PreferencesValue.userId,"");
  }
}
