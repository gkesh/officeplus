import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../models/location.dart';
import '../routes.dart';

class SubscriptionService {
  final FlutterSecureStorage storage;

  SubscriptionService({
    this.storage = const FlutterSecureStorage()
  });

  Future<Location> fetchLocation(int id) async {
    final String token = (await storage.read(key: "token"))!;

    final response = await http.get(
        Uri.parse('${Routes.locationApi}/$id'),
        headers: {
          'Authorization': 'Bearer $token'
        }
    );

    if (response.statusCode == 200) {
      return Location.fromJson(jsonDecode(response.body) as dynamic);
    } else {
      throw Exception('Location not found');
    }
  }

  Future<void> toggleDevice(int id) async {
    final String token = (await storage.read(key: "token"))!;

    final response = await http.get(
      Uri.parse('${Routes.devicesApi}/$id/toggle-state'),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );

    if (response.statusCode == 200) {
      return;
    } else {
      throw Exception('Failed to toggle device');
    }
  }
}