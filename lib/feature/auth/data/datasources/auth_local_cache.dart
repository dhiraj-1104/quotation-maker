


import "dart:convert";
import "dart:developer";

import "package:quotation_maker/feature/auth/data/models/user_model.dart";
import "package:shared_preferences/shared_preferences.dart";

class AuthLocalCache {
  final SharedPreferences prefs;
  AuthLocalCache({required this.prefs});

  Future<void> cacheUser(UserModel user)async{
    try{
      await prefs.setString("user", jsonEncode(user.toMap()));
      log("User data Successfully Cached : ${user.uid}");
    }catch(e){
      log("Error Occurred While Caching : ${e.toString()}");
      rethrow;
    }

  }

  UserModel? getCacheUser(){
    try{
      final data = prefs.getString("user");
      if(data == null){
       log("User Doesn't Exits in the Cache");
       return null;
      }
      log("User Successfully Retrieved From the Cached : $data");
      return UserModel.fromMap(jsonDecode(data));
    }catch (e){
      log("Error occurred while retrieving cached user : ${e.toString()}");
      rethrow;
    }

  }

  Future<void> clear() async{
    await prefs.remove("user");
    log("User data removed successfully");
  }
}