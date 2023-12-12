import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../models/user.dart';
import '../routes.dart';

class AuthService {
  final FlutterSecureStorage storage;

  AuthService({
    this.storage = const FlutterSecureStorage()
  });

  Future<bool> testConnection() async {
    final String? token = await storage.read(key: "token");

    if (token == null) {
      return false;
    }

    final response = await http.get(
        Uri.parse("${Routes.authApi}/profile"),
        headers: {
          'Authorization': 'Bearer $token'
        }
    );

    if (response.statusCode == 200) {
      final user = jsonDecode(response.body) as Map<String, dynamic>;
      return user['active'] == 1;
    }

    return false;
  }

  Future<User> initialize(http.Response response) async {
    await storage.write(key: "user", value: response.body);

    Map<String, dynamic> decodedUser = jsonDecode(response.body) as Map<String, dynamic>;
    final tokenExpiryDate = DateTime.now().add(Duration(seconds: decodedUser['expires_in'] as int));

    await storage.write(key: "token", value: decodedUser['access_token']);
    await storage.write(key: "token_expiry_date", value: tokenExpiryDate.toIso8601String());

    return User.fromJson(decodedUser);
  }

  Future<User> login(String phone, String password) async {
    final response = await http.post(
      Uri.parse("${Routes.authApi}/login"),
      body: {
        'phone': phone,
        'password': password
      }
    );

    if (response.statusCode == 200) {
      return initialize(response);
    } else {
      throw Exception('Failed to login user');
    }
  }

  Future<User> refresh() async {
    final String token = (await storage.read(key: "token"))!;
    final response = await http.post(
      Uri.parse("${Routes.authApi}/refresh"),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );

    if (response.statusCode == 200) {
      return initialize(response);
    } else {
      throw Exception("Failed to refresh token");
    }
  }

  Future<void> logout() async {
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
      await storage.delete(key: "maintenance");
    } else if (response.statusCode == 401) {
      await storage.delete(key: "user");
      await storage.delete(key: "token");
      await storage.delete(key: "maintenance");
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
      final Map<String, dynamic> user = jsonDecode(response.body) as Map<String, dynamic>;
      return User.fromJson(user);
    } else {
      throw Exception('Failed to register user');
    }
  }

  Future<User?> auth() async {
    String? encodedUser = await storage.read(key: "user");

    if (encodedUser != null) {
      return User.fromJson(jsonDecode(encodedUser));
    } else {
      return null;
    }
  }

  Future<bool?> verifyOtp(int id, String otp) async {
    final response = await http.post(
      Uri.parse("${Routes.authApi}/$id/verify"),
      body: {
        'otp': otp
      }
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body) as Map<String, dynamic>;
      if (data['verified']) {
        return true;
      } else {
        return false;
      }
    }

    return null;
  }

  Future<bool> resendOtp(int id) async {
    final response = await http.get(Uri.parse("${Routes.authApi}/$id/resend"));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body) as Map<String, dynamic>;
      return data['success'] as bool;
    }

    return false;
  }

  Future<Duration?> tokenExpiryDuration() async {
    String? tokenExpiryDateStr = (await storage.read(key: "token_expiry_date"));

    if (tokenExpiryDateStr == null) {
      return null;
    }

    DateTime tokenExpiryDate = DateTime.parse(tokenExpiryDateStr);
    return DateTime.now().difference(tokenExpiryDate);
  }
}