import 'dart:convert';
import 'package:http/http.dart' as http;

import '../routes.dart';
import '../models/location.dart';

class SubscriptionService {
  Future<Location> fetchLocation(int id) async {
    final response = await http.get(Uri.parse('${Routes.locationApi}/$id'));

    if (response.statusCode == 200) {
      return Location.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw Exception('Failed to load location');
    }
  }

  Future<void> toggleDevice(int id) async {
    final response = await http.get(Uri.parse('${Routes.devicesApi}/$id/toggle-state'));

    if (response.statusCode == 200) {
      return;
    } else {
      throw Exception('Failed to toggle device');
    }
  }
}