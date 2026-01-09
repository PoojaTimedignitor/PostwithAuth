
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenStoreProvider extends ChangeNotifier{

  String? token;

  Future<void> saveToken(String newToken)async{
    final pref = await SharedPreferences.getInstance();
    await pref.setString("token", newToken);
    token = newToken;
    print('Save Tokenn : $token');
    notifyListeners();
  }

  Future<String?> getToken()async{
    final pref = await SharedPreferences.getInstance();
    token = pref.getString("token");
    return token;
  }

  Future<void> clearToken() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove("token");
    token = null;
    print('Remove Tokenn : $token');
    notifyListeners();
  }
}









