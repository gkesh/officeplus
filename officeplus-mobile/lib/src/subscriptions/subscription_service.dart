import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../routes.dart';

class SubscriptionService {
  Future<void> toggleDevice(int id) async {
    const FlutterSecureStorage storage = FlutterSecureStorage();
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