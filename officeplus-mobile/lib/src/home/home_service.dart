import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:officeplus/src/routes.dart';

import '../models/invoice.dart';
import '../models/subscription.dart';

class HomeService {
  Future<List<Invoice>> invoices() async {
    const FlutterSecureStorage storage = FlutterSecureStorage();
    final String token = (await storage.read(key: "token"))!;

    final response = await http.get(
      Uri.parse(Routes.invoicesApi),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );

    if (response.statusCode == 200) {
      List<dynamic>? invoices = jsonDecode(response.body) as List<dynamic>?;

      if (invoices == null) {
        return [];
      }

      return invoices.map((dynamic json) => Invoice.fromJson(json as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Failed to fetch invoices');
    }
  }

  Future<List<Subscription>> subscriptions() async {
    const FlutterSecureStorage storage = FlutterSecureStorage();
    final String token = (await storage.read(key: "token"))!;

    final response = await http.get(
        Uri.parse(Routes.subscriptionApi),
        headers: {
          'Authorization': 'Bearer $token'
        }
    );

    if (response.statusCode == 200) {
      final List<dynamic>? subscriptions = jsonDecode(response.body) as List<dynamic>?;

      if (subscriptions == null) {
        return [];
      }
      return subscriptions.map((dynamic json) => Subscription.fromJson(json as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Failed fetch subscriptions');
    }
  }
}