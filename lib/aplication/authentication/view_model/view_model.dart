import 'package:api_authentication/aplication/authentication/service/service.dart';
import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier{
   final AuthService _authService = AuthService();
   bool _isloading = false;
   bool get isloading => _isloading;

   Map<String, dynamic>? _profile;
   Map<String, dynamic>? get profile => _profile;

  Future<bool> login(String email, String password)async{
    _isloading = true;
    notifyListeners();
try{
  final success = await _authService.login(email, password);
  _isloading = false;
  notifyListeners();

  if(success){
    await getProfile();
  }
  return success;
}catch(e){
  print(e);
  return false;
}

  }
  Future<void> getProfile()async{
    _profile = await _authService.getProfile();
    notifyListeners();
  }
  Future<void> refreshToken() async{
    await _authService.refreshToken();
    await getProfile();
  }
}