import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AuthService {
  final storage = const FlutterSecureStorage();

  final String baseUrl = "https://api.escuelajs.co/api/v1";
  Future<bool> login(String email, String password) async {

    final response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {"Content-Type":"application/json"},
      body: jsonEncode({
        "email": email,
        "password": password
      }),
    );
    if (response.statusCode == 200){
      final data = jsonDecode(response.body);

      await storage.write(key: "access_token", value: data["access_token"]);
      await storage.write(key: "refresh_token", value: data["refresh_token"]);

      return true;
    }
    return false;
  }

  Future getProfile() async{
    String? token = await storage.read(key: "access_token");

    final response = await http.get(
      Uri.parse("$baseUrl/auth/profile/"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"

      },
    );
    return jsonDecode(response.body);
  }

  Future  refreshToken()async{
    String? refresh = await  storage.read(key: "refresh_token");

    final response = await http.post(
      Uri.parse("$baseUrl/auth/refresh-token"),
      headers: {"Authorization": "Bearer $refresh"},
      body: jsonEncode({
        "refresh": refresh
      }),
    );
    if (response.statusCode== 200){
      final data = jsonDecode(response.body);
        await storage.write(key: "access_token", value: data["access_token"]);
        await storage.write(key: "refresh_token", value: data["refresh_token"]);
        return true;
    }
    return false;

  }
}
