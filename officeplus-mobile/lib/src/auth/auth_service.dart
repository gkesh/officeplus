import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../models/user.dart';
import '../routes.dart';

class AuthService {
  Future<User> login(String phone, String password) async {
    final response = await http.post(
      Uri.parse("${Routes.authApi}/login"),
      body: {
        'phone': phone,
        'password': password
      }
    );

    if (response.statusCode == 200) {
      const FlutterSecureStorage storage = FlutterSecureStorage();
      await storage.write(key: "user", value: response.body);

      Map<String, dynamic> decodedUser = jsonDecode(response.body) as Map<String, dynamic>;
      await storage.write(key: "token", value: decodedUser['access_token']);
      return User.fromJson(decodedUser);
    } else {
      throw Exception('Failed to login user');
    }
  }

  Future<void> logout() async {
    const FlutterSecureStorage storage = FlutterSecureStorage();
    final String token = (await storage.read(key: "token"))!;

    final response = await http.post(
      Uri.parse("${Routes.authApi}/logout"),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );

    if (response.statusCode == 200) {
      await storage.delete(key: "user");
      await storage.delete(key: "token");
    } else {
      throw Exception("Failed to sign out user");
    }
  }

  Future<User> register(User user) async {
    final response = await http.post(
        Uri.parse("${Routes.authApi}/register"),
        body: user.json()
    );

    if (response.statusCode == 201) {
      final Map<String, dynamic> user = (jsonDecode(response.body) as Map<String, dynamic>)['user'];
      return User.fromJson(user);
    } else {
      throw Exception('Failed to register user');
    }
  }

  Future<User?> auth() async {
    const FlutterSecureStorage storage = FlutterSecureStorage();
    String? encodedUser = await storage.read(key: "user");

    if (encodedUser != null) {
      return User.fromJson(jsonDecode(encodedUser));
    } else {
      return null;
    }
  }
}